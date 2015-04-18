From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mpd
Date: Sat, 18 Apr 2015 13:45:14 +0000
Message-ID: <7430.c94165745@nixpkgs.nixlore.dev>
In-Reply-To: <7430@nixpkgs.nixlore.dev>
References: <7430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7430#issuecomment-94165745
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought it was confusing that there were defaults on package arguments and in callPackage, and that not all the options were available through 'config.mpd'.

It is more noise, but the default arg function could be generalised so that its not package specific. Part of it is I am interested in using the config argument to nixpkgs more, which I don't see documented.
