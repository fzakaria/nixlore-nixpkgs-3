From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: RuneScape NXT Client (runescape-launcher)
Date: Tue, 16 Apr 2019 01:41:29 +0000
Message-ID: <30582.c483478539@nixpkgs.nixlore.dev>
In-Reply-To: <30582@nixpkgs.nixlore.dev>
References: <30582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30582#issuecomment-483478539
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After adding xdg_utils and firefox, the app seems to have feature parity with the Gentoo package.
I'm sure an option could be added at some point for xdg_utils, but for now, this is working fine.
The only catch is that the launcher must be closed manually after the client launches, though as mentioned, the Gentoo package suffers the same issue.
