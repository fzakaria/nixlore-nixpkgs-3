From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: fix dead homepages
Date: Tue, 29 Dec 2026 23:59:08 +0000
Message-ID: <608802.c8204062108@nixpkgs.nixlore.dev>
In-Reply-To: <608802@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802#issuecomment-8204062108
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229235908.6Yq4mDjNQfrXv2xottV3jC7krymUdtIbQdkttDCnZqo@z>

I've checked every single one now with live HTTP/DNS checks of both the old and replacement URLs. 

Dropped tcl changes since tcl-lang.org is live (missed this, sorry), and otherwise the remaining replacements point to active project pages: glibmm GNOME GitLab, gyp Chromium googlesource, omegat SourceForce, selinux-refpolicy + repoze-who on GitHub.
