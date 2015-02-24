From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unzip: fix for CVE-2014-9636 patch
Date: Tue, 24 Feb 2015 09:58:27 +0000
Message-ID: <6543.c75728289@nixpkgs.nixlore.dev>
In-Reply-To: <6543@nixpkgs.nixlore.dev>
References: <6543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6543#issuecomment-75728289
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! It's nice to have original (patch) authors pushing changes to nixpkgs.

At a glance, unzip changes might have nontrivial rebuild impact, and this change doesn't seem critical, so I pushed it to staging (should be in master within a week).
