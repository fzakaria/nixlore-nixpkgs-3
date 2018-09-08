From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Sat, 08 Sep 2018 20:07:27 +0000
Message-ID: <38991.c419669545@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-419669545
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The full locale archive-set has 109 MiB.  That seems quite a hit to include it everywhere (in glibc closure).
