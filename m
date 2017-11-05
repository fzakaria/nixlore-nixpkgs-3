From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 28
Date: Sun, 05 Nov 2017 10:33:57 +0000
Message-ID: <30959.c341963152@nixpkgs.nixlore.dev>
In-Reply-To: <30959@nixpkgs.nixlore.dev>
References: <30959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30959#issuecomment-341963152
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a libc problem: https://nvd.nist.gov/vuln/detail/CVE-2017-15670

Plan:
- [x] pick just the patch for 17.09, and verify there aren't more missed security patches; EDIT: 6566d0a1a26
- [x] on staging update to 2.26+stable directly, and get to nixos-unstable* soon
