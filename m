From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: enable build on macOS
Date: Sun, 18 Sep 2016 12:56:46 +0000
Message-ID: <18135.c247846205@nixpkgs.nixlore.dev>
In-Reply-To: <18135@nixpkgs.nixlore.dev>
References: <18135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18135#issuecomment-247846205
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The offending `inherit (cc) isClang` refers to `stdenv.cc.cc.isClang`, which looks wrong to me.
