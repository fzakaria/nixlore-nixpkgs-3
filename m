From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Intel Parallel Studio stdenv
Date: Sun, 10 Dec 2017 03:30:52 +0000
Message-ID: <32434.c350522565@nixpkgs.nixlore.dev>
In-Reply-To: <32434@nixpkgs.nixlore.dev>
References: <32434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32434#issuecomment-350522565
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ledettwy Definitely the best course of action.

However, do this work on top of #31182: it fixes #31104 (`buildFHSUserEnv` is broken at build time).
