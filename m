From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.1.5 -> 1.1.6
Date: Wed, 24 Jul 2019 06:26:50 +0000
Message-ID: <65315.c514498227@nixpkgs.nixlore.dev>
In-Reply-To: <65315@nixpkgs.nixlore.dev>
References: <65315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65315#issuecomment-514498227
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This comment

> Also you should switch this expression to use `mkDerivation` which will automatically add wrapQtAppsHook.
> to nativeBuildInputs without explicitly specifying this

still stands.
