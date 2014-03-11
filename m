From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Liferea 1.10.6 [revised pull request]
Date: Tue, 11 Mar 2014 20:36:44 +0000
Message-ID: <1906.c37346485@nixpkgs.nixlore.dev>
In-Reply-To: <1906@nixpkgs.nixlore.dev>
References: <1906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1906#issuecomment-37346485
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hints. Now I see in the logs what I suspected today:
`HTTP/1.1 6 TLS/SSL support not available; install glib-networking`

It works now for me, I'll prepare the commit (our glib_networking was very old, so I'm testing its update, too).
