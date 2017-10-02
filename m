From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container should use systemd-run -M <machine>
Date: Mon, 02 Oct 2017 14:18:00 +0000
Message-ID: <30019.c333548107@nixpkgs.nixlore.dev>
In-Reply-To: <30019@nixpkgs.nixlore.dev>
References: <30019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30019#issuecomment-333548107
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be fixed by adding `--pty`.
