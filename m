From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.9.3 -> 2.9.4 for three CVEs
Date: Thu, 26 May 2016 10:10:52 +0000
Message-ID: <15697.c221831672@nixpkgs.nixlore.dev>
In-Reply-To: <15697@nixpkgs.nixlore.dev>
References: <15697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15697#issuecomment-221831672
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting it would bring back security vulnerabilities, so I don't much like that. I was trying to find some public distro backporting (all) the patches, but I could find none yet, and doing it all myself would take quite some time.
