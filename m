From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeoffice: 971 -> 973
Date: Tue, 19 Nov 2019 07:29:01 +0000
Message-ID: <73704.c555371777@nixpkgs.nixlore.dev>
In-Reply-To: <73704@nixpkgs.nixlore.dev>
References: <73704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73704#issuecomment-555371777
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW. I also asked about their replacement of existing tarballs, which leads to checksum mismatches of the current version:

> This is a bit tricky for us. We have to version RPM and DEB packages, so we do the same for TGZ. And, since we send out e-mails with download links, we use .htaccess rewriting to always point them to the latest version. Could you host the TGZ packages yourselves? Then you are in control which version is delivered under which URL.

https://forum.softmaker.com/viewtopic.php?f=320&t=19327
