From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: set $USER environment variable
Date: Fri, 01 May 2020 00:07:49 +0000
Message-ID: <74538.c622183954@nixpkgs.nixlore.dev>
In-Reply-To: <74538@nixpkgs.nixlore.dev>
References: <74538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74538#issuecomment-622183954
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still getting "FATAL: $USER is not set..." trying to build tensorflow with the latest unstable channel (nix on RHEL7).
