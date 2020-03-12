From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 78: libarchive-3.4.0: 1 advisory
Date: Thu, 12 Mar 2020 20:02:28 +0000
Message-ID: <75501.c598387592@nixpkgs.nixlore.dev>
In-Reply-To: <75501@nixpkgs.nixlore.dev>
References: <75501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75501#issuecomment-598387592
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* nixos-unstable: libarchive-3.4.2 - unaffected
* nixos-20.03: libarchive-3.4.1 - unaffected but has [CVE-2020-9308](https://nvd.nist.gov/vuln/detail/CVE-2020-9308) CVSSv3=8.8 -> #82433
* nixos-19.09: libarchive-3.4.0 - affected, is it worth it to backport 3.4.2?
