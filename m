From: "cryptix" <cryptix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systrayhelper: 0.0.4 -> 0.0.5
Date: Thu, 13 Dec 2018 18:50:47 +0000
Message-ID: <51652.c447078351@nixpkgs.nixlore.dev>
In-Reply-To: <51652@nixpkgs.nixlore.dev>
References: <51652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51652#issuecomment-447078351
X-GitHub-Login: cryptix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rasendubi: indeed an oversight, thanks! 

I'll try to add the ffmpeg record mechanics in pre/postCheckHook so that I can use them through an override from the source.
