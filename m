From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] openjpeg: adding patch for CVE-2018-7648
Date: Thu, 01 Nov 2018 12:11:42 +0000
Message-ID: <49549.c435021911@nixpkgs.nixlore.dev>
In-Reply-To: <49549@nixpkgs.nixlore.dev>
References: <49549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49549#issuecomment-435021911
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As we have lots of full rebuilds scheduled for 18.09 due to security issues, let's keep collecting and merge them all together at once so Hydra only has one full rebuild to handle.

Please coordinate on Freenode in #nixos-security before merging this.
