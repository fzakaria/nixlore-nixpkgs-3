From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper around clang doesn't suppress default search paths
Date: Fri, 06 Feb 2015 14:19:12 +0000
Message-ID: <6164.c73242565@nixpkgs.nixlore.dev>
In-Reply-To: <6164@nixpkgs.nixlore.dev>
References: <6164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6164#issuecomment-73242565
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are just two files to patch and not too many lines inside
them. We also need to make sure we remove framework search paths on Mac OS.
Anyone feeling particularly inclined to take this?

On Friday, February 6, 2015, Shea Levy notifications@github.com wrote:

> I think this turns on how small/hard the patch is. If it's as trivial as
> the gcc one is (or was when I last checked), let's just do the patch.
> Otherwise we can move that in to cc-wrapper.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6164#issuecomment-73242191.
