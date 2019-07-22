From: "hauleth" <hauleth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow overriding SSL library in Erlang
Date: Mon, 22 Jul 2019 09:16:10 +0000
Message-ID: <65233.c513710869@nixpkgs.nixlore.dev>
In-Reply-To: <65233@nixpkgs.nixlore.dev>
References: <65233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65233#issuecomment-513710869
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnAZoidberg I am not much experienced with Nix yet, but AFAIK this will still not work, as `override` works only on the derivation itself, not on it's environment (aka wrapping function).
