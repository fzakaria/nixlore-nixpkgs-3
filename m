From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compiling native gcc for AArch64 fails with "unable to emulate HF" error
Date: Tue, 20 Feb 2018 19:45:46 +0000
Message-ID: <35106.c367096462@nixpkgs.nixlore.dev>
In-Reply-To: <35106@nixpkgs.nixlore.dev>
References: <35106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35106#issuecomment-367096462
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a regression. See the cross-stdenv jobs in https://hydra.nixos.org/jobset/nixpkgs/cross-trunk, which require build != host == target GCC. About to board a flight so no time to diagnose further.
