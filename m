From: "MishowHD" <MishowHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.11] dux-shell: patch security fixes from 2.2.0
Date: Tue, 29 Dec 2026 08:59:29 +0000
Message-ID: <608090.c8180213766@nixpkgs.nixlore.dev>
In-Reply-To: <608090@nixpkgs.nixlore.dev>
References: <608090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608090#issuecomment-8180213766
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.2.0 removes the .quickshell.package module options and changes dux-files to enable the setuid pkexec wrapper by default, so it's not fully backwards-compatible; 2.2.1 is also pending in #604588. I'd keep the targeted security backport in #608090.
