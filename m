From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expose gcov, gcc-ar, gcc-ranlib and others gcc tools in gcc-wrapper (fixes #86272)
Date: Wed, 20 May 2020 14:17:22 +0000
Message-ID: <88202.c631502090@nixpkgs.nixlore.dev>
In-Reply-To: <88202@nixpkgs.nixlore.dev>
References: <88202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88202#issuecomment-631502090
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I thought this was about during builds too, but I see with https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/setup-hook.sh#L91-L94 (and a corresponding line in `bintools-wrapper`) that's already fixed. Then for consistency we with those we should definitely do it the extra-dep (not extra wrapper) way.

I can't say I understand that thing in the meta either, but maybe just try it? If it works for one it should work for the other, right?
