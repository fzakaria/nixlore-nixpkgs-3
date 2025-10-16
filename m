From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vixie cron email not accepted by gmail
Date: Thu, 16 Oct 2025 00:38:28 +0000
Message-ID: <70562.c3408738968@nixpkgs.nixlore.dev>
In-Reply-To: <70562@nixpkgs.nixlore.dev>
References: <70562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70562#issuecomment-3408738968
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for your comments @AndersonTorres!

i created #452426 because it looks like `cronie` tries to write to the nix store... i'll play around with it a bit and see if `cronie` is a suitable replacement for `cron` in our module and report back
