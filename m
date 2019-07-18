From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build iris
Date: Thu, 18 Jul 2019 21:39:14 +0000
Message-ID: <65017.c512998641@nixpkgs.nixlore.dev>
In-Reply-To: <65017@nixpkgs.nixlore.dev>
References: <65017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65017#issuecomment-512998641
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cool, this works: https://github.com/colemickens/nixcfg/commit/5307eca318604dfedb5c2c21715a5a10bd5a3d53

I am far from an expert, but from what I'm reading we can remove the s3tc stuff: https://arch-dev-public.archlinux.narkive.com/ApEYtwBN/removal-of-lib32-libtxc-dxtn-and-libtxc-dxtn-from-repositories
