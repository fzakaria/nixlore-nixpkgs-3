From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime3: fix gksu support
Date: Mon, 17 Jun 2019 10:35:24 +0000
Message-ID: <63236.c502629138@nixpkgs.nixlore.dev>
In-Reply-To: <63236@nixpkgs.nixlore.dev>
References: <63236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63236#issuecomment-502629138
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At minimum, you will need `security.polkit.enable = true;` and then some polkit agent. Maybe `polkit_gnome` as documented in [Xfce section](https://nixos.org/nixos/manual/index.html#sec-xfce-polkit) of the manual.
