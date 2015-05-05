From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn service waits a long time and fails
Date: Tue, 05 May 2015 14:22:56 +0000
Message-ID: <7703.c99093392@nixpkgs.nixlore.dev>
In-Reply-To: <7703@nixpkgs.nixlore.dev>
References: <7703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7703#issuecomment-99093392
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you actually get a password prompt? I think systemctl always starts `systemd-tty-ask-password-agent --watch` to handle password prompts even if there are none.
