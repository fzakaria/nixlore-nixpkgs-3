From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 79: git-2.23.1: 3 advisories
Date: Thu, 16 Apr 2020 13:49:14 +0000
Message-ID: <75974.c614664842@nixpkgs.nixlore.dev>
In-Reply-To: <75974@nixpkgs.nixlore.dev>
References: <75974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75974#issuecomment-614664842
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These CVEs seem to only affect Jenkins Git Plugin.

But here is a real git vulnerability found in that version: [CVE-2020-5260](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2020-5260)

https://github.com/git/git/security/advisories/GHSA-qm7j-c969-7j4q

Related PRs:

- https://github.com/NixOS/nixpkgs/pull/85263
- https://github.com/NixOS/nixpkgs/pull/85277
