From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Speed up `nix-env -i`
Date: Sat, 28 Feb 2015 08:37:57 +0000
Message-ID: <6594.c76517276@nixpkgs.nixlore.dev>
In-Reply-To: <6594@nixpkgs.nixlore.dev>
References: <6594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6594#issuecomment-76517276
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens: that would break the same-name priority semantics we had until now.

I'm not saying we shouldn't change the semantics - maybe we can design a significantly better way - but it shouldn't be switched lightly (it would also need changes of some nixpkgs code most likely).
