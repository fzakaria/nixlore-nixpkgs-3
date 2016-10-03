From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd.time manpage broken
Date: Mon, 03 Oct 2016 20:22:04 +0000
Message-ID: <18986.c251215428@nixpkgs.nixlore.dev>
In-Reply-To: <18986@nixpkgs.nixlore.dev>
References: <18986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18986#issuecomment-251215428
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I do: `nix-shell -p groff --run "man systemd.time"` the manpage is also rendered correct.
