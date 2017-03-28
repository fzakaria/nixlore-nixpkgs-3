From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to fix substitute stdenv command in setup.sh?
Date: Tue, 28 Mar 2017 20:40:10 +0000
Message-ID: <24372.c289897518@nixpkgs.nixlore.dev>
In-Reply-To: <24372@nixpkgs.nixlore.dev>
References: <24372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24372#issuecomment-289897518
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't see how a small C program could be a larger headache during bootstrapping than the larger ones we have there (e.g. `sed`).

Note that there's another similar problem that we don't solve properly yet, and it wouldn't be complicated in C: listing all environment variables for `substituteAll` &ndash; see the complex discussion around https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-254043774
