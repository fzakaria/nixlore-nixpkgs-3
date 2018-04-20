From: "rbvermaa" <rbvermaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google cloud image for 18.03 is not public.
Date: Fri, 20 Apr 2018 09:43:04 +0000
Message-ID: <38623.c383044403@nixpkgs.nixlore.dev>
In-Reply-To: <38623@nixpkgs.nixlore.dev>
References: <38623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38623#issuecomment-383044403
X-GitHub-Login: rbvermaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have removed that image, as the nixos-images bucket is an old bucket. Probably got upload accidentally, when the creation script referred to it still.

I tried generating a new image, however, that has issues connecting via ssh (nixops), as some code was removed from nixpkgs that downloads SSH host key from metadata in a2c900dc879f71a658a5f17d9d83f9e79b25787d. 

I might have time to look into that next week. Not sure yet what the correct way forward is.
