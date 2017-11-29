From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt48: match whitespace in context of patch to better apply on @dtzWill's tree and maybe future nixpkgs too
Date: Wed, 29 Nov 2017 14:34:01 +0000
Message-ID: <32173.c347878057@nixpkgs.nixlore.dev>
In-Reply-To: <32173@nixpkgs.nixlore.dev>
References: <32173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32173#issuecomment-347878057
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right that my editor has replaced tabs with spaces, but both `patch` and `make` accept it and it builds on Hydra (at least on Linux): https://hydra.nixos.org/eval/1414656?filter=qt48&#tabs-still-succeed . Do you have an idea why it does not work for you?
