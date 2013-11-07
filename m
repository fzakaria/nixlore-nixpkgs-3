From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld on MacOS X 10.9 doesn't accept -E and -rpath options anymore
Date: Thu, 07 Nov 2013 16:48:57 +0000
Message-ID: <1157.c27982841@nixpkgs.nixlore.dev>
In-Reply-To: <1157@nixpkgs.nixlore.dev>
References: <1157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1157#issuecomment-27982841
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, there's been very little effort to make things work on MacOS, that's IMO the main reason. On homebrew there was surely much work done to make stuff work OK. Most of these tweaks _should_ be directly portable to nix, so it's not like starting all over, but _someone_ would have to do it first.

AFAIK almost none of the most active contributors own/use a Mac, so it's very difficult for them to fix things -- they only have Hydra for detecting some build problems, with a prohibitive latency and cluttering the repo history.
