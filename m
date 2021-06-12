From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add 'confinement' options to systemd.services
Date: Sat, 12 Jun 2021 10:56:07 +0000
Message-ID: <57519.c860036885@nixpkgs.nixlore.dev>
In-Reply-To: <57519@nixpkgs.nixlore.dev>
References: <57519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57519#issuecomment-860036885
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`DynamicUser` forces `ProtectSystem` and `ProtectHome`, which override `TemporaryFilesystem`.](https://github.com/systemd/systemd/issues/18999#issuecomment-798919429)
