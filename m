From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gpgme: 1.10.0 -> 1.11.1
Date: Mon, 23 Apr 2018 20:05:36 +0000
Message-ID: <39369.c383705072@nixpkgs.nixlore.dev>
In-Reply-To: <39369@nixpkgs.nixlore.dev>
References: <39369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39369#issuecomment-383705072
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.  The updates mix features and fixes, as most projects do, though I see nothing scary in there.  Rebuilding is the least part, as that occasionally happens anyway; we even seem to have a CVE open against systemd on 18.03 ATM.  The worst part is probably that gpgme only hit master now and it isn't in the unstable channel yet, so there's been probably very little testing here so far.
