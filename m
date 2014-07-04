From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd journal is no longer readable by users in "systemd-journal" group
Date: Fri, 04 Jul 2014 18:03:45 +0000
Message-ID: <2865.c48063628@nixpkgs.nixlore.dev>
In-Reply-To: <2865@nixpkgs.nixlore.dev>
References: <2865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2865#issuecomment-48063628
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@1126, Just tested it: "sudo journal -f" in one terminal and "sudo nixos-rebuild switch" in another. There was no suspicious output in the journal regarding /var/log/journal or its permissions.

Btw, am I the only one having this issue?
