From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Wed, 22 Jun 2016 12:26:04 +0000
Message-ID: <16391.c227727257@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-227727257
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I have at least one hash mismatch during build process

output path ‘/nix/store/ck5gjbj2zf85bpjrw4vwm0n9cfn456sg-koma-script.tar.xz’ has sha512 hash ‘2lbvzgifrpfkmhvv9pcqpv4mcr3sdb4iv99qmzgwb6lagli0l8c93nzxviw2lclyy0gb69i264wcbs4nl4ax7zsq3a3n4mcjimnlcm2’ when ‘2pbcb0jwlfy76z673sxapb3gaca4hd6i15q7865gh45vkgjvv01x18xps1f15micfakzsccync0wl7mj1x2a0rmb0i006lnqrscs5if’ was expected

I still curious, why  hashes in CTAN changes
