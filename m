From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 16
Date: Wed, 04 Jan 2017 16:07:41 +0000
Message-ID: <21642.c270409468@nixpkgs.nixlore.dev>
In-Reply-To: <21642@nixpkgs.nixlore.dev>
References: <21642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21642#issuecomment-270409468
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for MariaDB: we are one patchlevel behind, and the freshest version doesn't have fixed vulnerabilities listed in release notes.

As for MySQL: the CVE is originally about MySQL. I wasn't sure we even still _have_ Oracle MySQL. But yeah, we are behind by a single patchlevel on 5.5 and 5.7, and there are security notes for each of them, will update if it is simple enough…
