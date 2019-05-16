From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Issue 61250 coreutils disable test on musl
Date: Thu, 16 May 2019 07:41:10 +0000
Message-ID: <61471.c492955782@nixpkgs.nixlore.dev>
In-Reply-To: <61471@nixpkgs.nixlore.dev>
References: <61471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61471#issuecomment-492955782
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work tracking that down.
I wonder if coreutils should have `tzdata`  included in `buildInputs`, so that these are actually executed in sandboxed mode?
