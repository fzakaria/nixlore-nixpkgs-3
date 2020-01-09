From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add shared-mime-info to pcmanfm-qt
Date: Thu, 09 Jan 2020 08:54:01 +0000
Message-ID: <76901.c572457373@nixpkgs.nixlore.dev>
In-Reply-To: <76901@nixpkgs.nixlore.dev>
References: <76901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76901#issuecomment-572457373
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. But when multiple applications are associated with the same mime type, the associations are currently somewhat arbitary. I see a similiar effect with `.mp3`-Files: When `nixos-rebuild switch --upgrades` brings in a fresh Firefox, `.mp3`s open in FF instead of VLC until next reboot. But having folders opening in `vscode` is the most annoying issue.
Maybe this issue is a more general LXQT-Desktop thing.
