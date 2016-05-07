From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_38: update hashes and fix on darwin
Date: Sat, 07 May 2016 10:14:49 +0000
Message-ID: <15252.c217626821@nixpkgs.nixlore.dev>
In-Reply-To: <15252@nixpkgs.nixlore.dev>
References: <15252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15252#issuecomment-217626821
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`overrideDerivation` is (said to) better be avoided in default code. Why not put that conditional phase directly into the source?
