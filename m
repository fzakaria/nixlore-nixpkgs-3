From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Suitable clang stdenv for Darwin
Date: Tue, 14 Oct 2014 19:01:45 +0000
Message-ID: <3661.c59098102@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661#issuecomment-59098102
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep! All safe and legal, too! To be clear, I see that as an interim stage to facilitate testing of the new environment. Still pushing hard in the "free bootstrap" direction for the stdenv, although certain Mac-specific packages might still depend on the command-line SDK (no credentials required as of yesterday) or even the full Xcode SDK (will always require credentials, but won't often be necessary unless you're developing Mac GUI apps or iOS apps)
