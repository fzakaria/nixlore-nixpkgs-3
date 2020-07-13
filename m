From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fractal Missing libsecret Dependency
Date: Mon, 13 Jul 2020 03:33:37 +0000
Message-ID: <88094.c657340229@nixpkgs.nixlore.dev>
In-Reply-To: <88094@nixpkgs.nixlore.dev>
References: <88094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88094#issuecomment-657340229
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The message is actually incorrect. It uses secret service directly through D-Bus, so you need to install some implementation, for example gnome keyring through NixOS module. See also https://github.com/NixOS/nixpkgs/pull/57328#issuecomment-481468073
