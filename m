From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod not working with ghc7103
Date: Thu, 22 Jun 2017 09:06:19 +0000
Message-ID: <26468.c310322069@nixpkgs.nixlore.dev>
In-Reply-To: <26468@nixpkgs.nixlore.dev>
References: <26468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26468#issuecomment-310322069
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A dirty fix: remove ghc-mod override seem to fix the build problem (30127b7).
