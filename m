From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: Add openal support
Date: Sun, 25 Mar 2018 12:44:06 +0000
Message-ID: <37745.c375967797@nixpkgs.nixlore.dev>
In-Reply-To: <37745@nixpkgs.nixlore.dev>
References: <37745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37745#issuecomment-375967797
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the darwin build for me:
```
    ++ optional (openalSupport && stdenv.isDarwin) darwin.apple_sdk.frameworks.OpenAL
```
