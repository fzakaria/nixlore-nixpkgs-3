From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Mon, 08 Jul 2019 14:31:50 +0000
Message-ID: <63863.c509249914@nixpkgs.nixlore.dev>
In-Reply-To: <63863@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#issuecomment-509249914
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this latest push, I have:

- Added a test.
- Made `services.yggdrasil.config` into a Nix attribute set.
- Added a new option `services.yggdrasil.denyDhcpcdInterfaces` so dhcpcd broadcasts can be suppressed on TAP interfaces.
- Added an assertion on `config.networking.enableIPv6`.
