From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv fixupPhase breaks packages for which $out isn't a directory
Date: Mon, 29 Jan 2018 20:26:59 +0000
Message-ID: <34366.c361375253@nixpkgs.nixlore.dev>
In-Reply-To: <34366@nixpkgs.nixlore.dev>
References: <34366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34366#issuecomment-361375253
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 says that using `stdenvNoCC` in place of `stdenv` will be a reasonable workaround for the time being.
