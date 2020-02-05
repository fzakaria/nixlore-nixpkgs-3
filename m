From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: add keyFiles option
Date: Wed, 05 Feb 2020 15:58:41 +0000
Message-ID: <79266.c582477107@nixpkgs.nixlore.dev>
In-Reply-To: <79266@nixpkgs.nixlore.dev>
References: <79266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79266#issuecomment-582477107
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I though about adding an `systemd.services.knot.keyFiles = [ "/path/to/tsig.conf" ];`.
Those would be copied to `/var/lib/knot/keys.d` and than included in knot's default configuration.
