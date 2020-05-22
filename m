From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: openssl-1.1.1g: 3 advisories
Date: Fri, 22 May 2020 07:39:11 +0000
Message-ID: <88371.c632545570@nixpkgs.nixlore.dev>
In-Reply-To: <88371@nixpkgs.nixlore.dev>
References: <88371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88371#issuecomment-632545570
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do these two tickets differ?  In any case, the CVEs are about some ruby libraries and apache.  Our `apacheHttpd_2_4` is a fresh version, [not missing any fixes](https://httpd.apache.org/security/vulnerabilities_24.html) (even on 20.03).
