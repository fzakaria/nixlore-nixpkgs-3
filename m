From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Supertab (vim plugin) is broken in NixOS 17.03
Date: Tue, 28 Mar 2017 17:56:09 +0000
Message-ID: <24336.c289852242@nixpkgs.nixlore.dev>
In-Reply-To: <24336@nixpkgs.nixlore.dev>
References: <24336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24336#issuecomment-289852242
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a quick look at this; it looks like it's actually an interaction between YouCompleteMe and Supertab (at least, Supertab alone didn't reproduce for me).  My guess is that NixOS 17.03 has a newer version of one or both, and it's actually an upstream problem, but will likely dig a bit more over the next couple days as I have time.
