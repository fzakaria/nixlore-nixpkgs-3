From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-derivation: install all outputs
Date: Mon, 30 Jul 2018 07:31:47 +0000
Message-ID: <44168.c408773031@nixpkgs.nixlore.dev>
In-Reply-To: <44168@nixpkgs.nixlore.dev>
References: <44168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44168#issuecomment-408773031
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't noticed extraneous (unused) outputs being downloaded; that would be a bug.  (Unless e.g. the usual case that `.bin` is installed and it depends on `.out`, but that's basically intentional.  I meant mainly `.dev`, i.e. the main motivator behind splitting.)
