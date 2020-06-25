From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: php-7.4.6: 2 advisories
Date: Thu, 25 Jun 2020 14:05:41 +0000
Message-ID: <88381.c649564037@nixpkgs.nixlore.dev>
In-Reply-To: <88381@nixpkgs.nixlore.dev>
References: <88381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88381#issuecomment-649564037
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://nvd.nist.gov/vuln/detail/CVE-2020-7065 talks about PHP 7.4.34 which does not exist. The mentioned mb_strtolower bug has been fixed in 7.4.4 and 7.3.16. So this is a false positive.
- Similar for https://nvd.nist.gov/vuln/detail/CVE-2020-7064: bogus PHP versions mentioned in the CVE. PHP 7.4.34 does not exist again, and the changelogs don't mention anything similar for 7.3.16.
