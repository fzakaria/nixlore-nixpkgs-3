From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support configuring NTP from DHCP
Date: Wed, 02 Aug 2017 15:39:07 +0000
Message-ID: <27874.c319710857@nixpkgs.nixlore.dev>
In-Reply-To: <27874@nixpkgs.nixlore.dev>
References: <27874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27874#issuecomment-319710857
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell, `timesyncd` has some options for it but our NixOS module doesn't expose them, and there's nothing easy I can see for the more conventional `ntpd` pathway.
