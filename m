From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename several GNOME3 options
Date: Thu, 08 Aug 2019 01:03:14 +0000
Message-ID: <66302.c519322377@nixpkgs.nixlore.dev>
In-Reply-To: <66302@nixpkgs.nixlore.dev>
References: <66302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66302#issuecomment-519322377
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, why do these modules need `services.dbus.packages` when `config.system.path` is already added already?

I do not think they need it. Remember that dconf service worked even when it was in `environment.systemPackages` (or when it got into environment from `propagatedUserEnvPkgs`).
