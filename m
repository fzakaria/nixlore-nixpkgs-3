From: "msackman" <msackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Erlang add erl call to bin
Date: Fri, 07 Mar 2014 12:23:29 +0000
Message-ID: <1845.c37019445@nixpkgs.nixlore.dev>
In-Reply-To: <1845@nixpkgs.nixlore.dev>
References: <1845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1845#issuecomment-37019445
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$> nix-env -i erlang
$> erl_call
command not found.

With my patch applied, the command is found.
