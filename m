From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should cabal.mkDerivation reset modification times?
Date: Tue, 26 Nov 2013 17:00:05 +0000
Message-ID: <1280.c29310224@nixpkgs.nixlore.dev>
In-Reply-To: <1280@nixpkgs.nixlore.dev>
References: <1280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1280#issuecomment-29310224
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In regards to `--touch` it sounds like a worth while step to me. You mention that not all variants of `tar` support this flag, but don't we build `tar` ourselves?
