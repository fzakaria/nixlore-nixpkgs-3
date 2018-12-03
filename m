From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: fix and add extra KDE mirrors
Date: Mon, 03 Dec 2018 23:13:46 +0000
Message-ID: <51480.c443906857@nixpkgs.nixlore.dev>
In-Reply-To: <51480@nixpkgs.nixlore.dev>
References: <51480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51480#issuecomment-443906857
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.
I would maybe have kept one FTP mirror at the end of the list, for the unlikely scenario where everyone's httpd goes unreachable but ftp daemons are still up. But minor nitpick.
