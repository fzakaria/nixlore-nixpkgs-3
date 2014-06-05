From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix cygwin support and add support for x86_64-cygwin
Date: Thu, 05 Jun 2014 21:46:28 +0000
Message-ID: <2823.c45279335@nixpkgs.nixlore.dev>
In-Reply-To: <2823@nixpkgs.nixlore.dev>
References: <2823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2823#issuecomment-45279335
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks stdenv-changing due to whitespace stuff in perl. After Hydra recovers from security rebuilds, I'll add it to the stdenv choice that's getting ready for merge to master.
