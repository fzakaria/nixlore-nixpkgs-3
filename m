From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken PCRE JIT in PHP SAPI module for Apache
Date: Fri, 10 Nov 2017 20:11:47 +0000
Message-ID: <31499.c343574041@nixpkgs.nixlore.dev>
In-Reply-To: <31499@nixpkgs.nixlore.dev>
References: <31499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31499#issuecomment-343574041
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They should have patched it already, see the changelog at http://www.php.net/ChangeLog-7.php#7.1.11:

> * PCRE:
>   * Fixed bug #75207 (applied upstream patch for CVE-2016-1283).
