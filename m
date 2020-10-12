From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/containers: add unprivileged option
Date: Mon, 12 Oct 2020 19:45:26 +0000
Message-ID: <67336.c707311635@nixpkgs.nixlore.dev>
In-Reply-To: <67336@nixpkgs.nixlore.dev>
References: <67336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67336#issuecomment-707311635
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak yes, I think we will have the right systemd version in 20.09. However, #67332 was reverted, so we need to fix that first now. Ideally, we would also refactor the whole nixos-containers module to use .nspawn files which simplify things a lot.
