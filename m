From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: The option `services.gnome3.gnome-disks' defined in `/etc/nixos/configuration.nix' does not exist.
Date: Tue, 09 May 2017 09:10:07 +0000
Message-ID: <25606.c300106434@nixpkgs.nixlore.dev>
In-Reply-To: <25606@nixpkgs.nixlore.dev>
References: <25606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25606#issuecomment-300106434
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks to have been added only 3 days ago whereas c5badb123a is 6 days old and doesn't include that commit (am assuming your NixOS installation is based on c5badb123a).
Seems you might be on unstable channel so you would need to wait for it to update, you can check its status at http://howoldis.herokuapp.com/
