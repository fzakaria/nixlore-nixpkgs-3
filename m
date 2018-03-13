From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Printers
Date: Tue, 13 Mar 2018 10:13:26 +0000
Message-ID: <13300.c372614157@nixpkgs.nixlore.dev>
In-Reply-To: <13300@nixpkgs.nixlore.dev>
References: <13300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13300#issuecomment-372614157
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@olejorgenb I think if you could open a PR to the docs with at least the “Basic configuration” part of https://nixos.wiki/wiki/Printing (and the rest if you can confirm it's still up-to-date) it would be great!

About the gutenprint thing, I don't think it's required any longer, given “If this list contains Gutenprint (i.e. a derivation with meta.isGutenprint = true) the PPD files in /var/lib/cups/ppd will be updated automatically to avoid errors due to incompatible versions.” in the documentation for `services.printing.drivers`.
