From: "psifidotos" <psifidotos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: latte-dock: customizations are not preserved after process ends
Date: Sat, 14 Apr 2018 17:09:29 +0000
Message-ID: <38938.c381344197@nixpkgs.nixlore.dev>
In-Reply-To: <38938@nixpkgs.nixlore.dev>
References: <38938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38938#issuecomment-381344197
X-GitHub-Login: psifidotos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

has been reported here: https://github.com/psifidotos/Latte-Dock/issues/980

as a workaround until the fix lands in master version you can do the following:

1. close Latte
2. change file permissions for all layouts in `~/.config/latte` and make them writeable from the user.
3. start Latte
