-- Needawebsite Schema

-- Portfolios table for freelancers
CREATE TABLE public.portfolios (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    phone_number TEXT NOT NULL,
    category TEXT NOT NULL,
    price DECIMAL NOT NULL,
    title TEXT NOT NULL,
    description TEXT,
    website_link TEXT,
    video_url TEXT,
    image_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Job requests table for businesses
CREATE TABLE public.job_requests (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    phone_number TEXT NOT NULL,
    title TEXT NOT NULL,
    description TEXT,
    price DECIMAL NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Enable RLS
ALTER TABLE public.portfolios ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.job_requests ENABLE ROW LEVEL SECURITY;

-- Create policies for public access
CREATE POLICY "Public portfolios access" ON public.portfolios FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Public job requests access" ON public.job_requests FOR ALL USING (true) WITH CHECK (true);

-- Storage setup (Bucket: 'portfolios')
-- Note: Buckets and policies usually need to be created via the Supabase dashboard or API
-- INSERT INTO storage.buckets (id, name, public) VALUES ('portfolios', 'portfolios', true);
-- CREATE POLICY "Public Access" ON storage.objects FOR SELECT USING (bucket_id = 'portfolios');
-- CREATE POLICY "Public Upload" ON storage.objects FOR INSERT WITH CHECK (bucket_id = 'portfolios');
