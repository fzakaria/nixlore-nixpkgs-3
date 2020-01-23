From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/amazon-init.nix: add git/tar/gz, fix AMI configuration
Date: Thu, 23 Jan 2020 13:27:54 +0000
Message-ID: <78363.c577681031@nixpkgs.nixlore.dev>
In-Reply-To: <78363@nixpkgs.nixlore.dev>
References: <78363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78363#issuecomment-577681031
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `configuration` is useful to prepopulate AMIs with useful things (default users, default substituters) and to set system label and AMI name for upload to AWS (we suffix it with `-serokell` for identification, and also incorporate a second git ref for the repo that contains the wrapping AMI config.
