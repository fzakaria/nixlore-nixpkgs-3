From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/graylog: use `types.lines` for extraConfig
Date: Sat, 06 Jul 2019 18:25:50 +0000
Message-ID: <64390.c508945365@nixpkgs.nixlore.dev>
In-Reply-To: <64390@nixpkgs.nixlore.dev>
References: <64390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64390#issuecomment-508945365
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I assume the chance of this breaking any existing setup is almost zero?

I'd say yes. Until now evaluation would fail when having multiple `extraConfig `declarations at the same priority and hence an undeployable configuration.
