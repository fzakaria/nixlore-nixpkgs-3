From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Printers
Date: Wed, 16 Mar 2016 23:07:45 +0000
Message-ID: <13300.c197596328@nixpkgs.nixlore.dev>
In-Reply-To: <13300@nixpkgs.nixlore.dev>
References: <13300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13300#issuecomment-197596328
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed now -- you can choose printer from the list, as you'd do in an ordinary Linux distribution. Use `services.printing.gutenprint` instead of `drivers = [ gutenprint ]` to get proper PPDs auto-updating.
