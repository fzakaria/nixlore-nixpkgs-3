From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC-8.0.1: Loading temp shared object failed
Date: Sun, 09 Oct 2016 20:06:33 +0000
Message-ID: <18558.c252509202@nixpkgs.nixlore.dev>
In-Reply-To: <18558@nixpkgs.nixlore.dev>
References: <18558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18558#issuecomment-252509202
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti other people seem to get [related errors](https://github.com/LumiGuide/haskell-opencv/issues/65#issuecomment-252408724). Do you think it makes sense to disable `bindnow` for all haskell packages?
