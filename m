From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rethink CI
Date: Mon, 07 Mar 2016 11:51:37 +0000
Message-ID: <12968.c193219275@nixpkgs.nixlore.dev>
In-Reply-To: <12968@nixpkgs.nixlore.dev>
References: <12968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12968#issuecomment-193219275
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt caching will help much since it is simply uploading to s3. So it should be roughly the same speed as downloading from the binary cache. The one benefit is that you might have more packages cached. 

On another note male sure that you run a gc before the cache is saves to keep it lean and effective.
