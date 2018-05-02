From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration: use Net::DBus to retrieve the list of units
Date: Wed, 02 May 2018 20:03:03 +0000
Message-ID: <28206.c386102979@nixpkgs.nixlore.dev>
In-Reply-To: <28206@nixpkgs.nixlore.dev>
References: <28206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28206#issuecomment-386102979
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is breaking something:

https://hydra.nixos.org/build/73531916/nixlog/1

Reverted in ca30c5e061e
