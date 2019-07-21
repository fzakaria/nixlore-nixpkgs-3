From: "hauleth" <hauleth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow overriding SSL library in Erlang
Date: Sun, 21 Jul 2019 18:44:38 +0000
Message-ID: <65233.c513577832@nixpkgs.nixlore.dev>
In-Reply-To: <65233@nixpkgs.nixlore.dev>
References: <65233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65233#issuecomment-513577832
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnAZoidberg I can pass it, but not as a `override` value. Instead I need to use `callErlang` and full path to `R22.nix`.
