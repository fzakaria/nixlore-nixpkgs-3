From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgcc_s.so is missing from glibc when cross compiling
Date: Thu, 18 Aug 2022 05:54:55 +0000
Message-ID: <40797.c1219067494@nixpkgs.nixlore.dev>
In-Reply-To: <40797@nixpkgs.nixlore.dev>
References: <40797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40797#issuecomment-1219067494
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `libgcc_s.so.1` from `glibc` also needs a bit of work. Added TODOs in https://github.com/NixOS/nixpkgs/pull/187225
