From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] mate: update to version 1.24.0
Date: Fri, 14 Feb 2020 20:20:12 +0000
Message-ID: <79939.c586457408@nixpkgs.nixlore.dev>
In-Reply-To: <79939@nixpkgs.nixlore.dev>
References: <79939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79939#issuecomment-586457408
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @romildo mate-user-guide doesn't launch in the session.
> Looking at the desktop file
> 
> ```
> Exec=yelp help:mate-user-guide
> ```
> 
> You need to install `yelp` in `mate.nix`.
> I'm pretty sure it has an impurity that it has to be in systemPackages.

Wouldn't it be enough to use the full path for `yelp` in the desktop file?
