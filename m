From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: 2.3.0 -> 2.3.1
Date: Mon, 20 Jan 2020 20:10:22 +0000
Message-ID: <77017.c576415321@nixpkgs.nixlore.dev>
In-Reply-To: <77017@nixpkgs.nixlore.dev>
References: <77017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77017#issuecomment-576415321
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release fixes [CVE-2019-2228](https://nvd.nist.gov/vuln/detail/CVE-2019-2228) according to the release notes.

> In array_find of array.c, there is a possible out-of-bounds read due to an incorrect bounds check. This could lead to local information disclosure in the printer spooler with no additional execution privileges needed. User interaction is not needed for exploitation.
