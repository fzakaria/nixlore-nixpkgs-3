From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run second Xorg session: Error compiling keymap (server-1)
Date: Mon, 26 Feb 2024 08:34:42 +0000
Message-ID: <16472.c1963574271@nixpkgs.nixlore.dev>
In-Reply-To: <16472@nixpkgs.nixlore.dev>
References: <16472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16472#issuecomment-1963574271
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure it should be closed as WONTFIX not FIXED. I don't see any multi-X-session support in either code or docs, and with systemd you need to generate a service.
