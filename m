From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building images doesn't work with Nix 1.12 on NixOS
Date: Mon, 04 Sep 2017 20:43:01 +0000
Message-ID: <28768.c327025919@nixpkgs.nixlore.dev>
In-Reply-To: <28768@nixpkgs.nixlore.dev>
References: <28768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28768#issuecomment-327025919
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg what is the fix to make sure Nix store timestamps are all epoch and never get set to something slightly different? :) Is there a Nix/NixOS option i should know about? I am seeing this issue on EC2 instances I built from master recently. (I am not modifying the timestamps via my own actions, I am merely attempting to build images on NixOS Ec2 images.)
