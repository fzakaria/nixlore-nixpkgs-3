From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: 1.17 -> 1.18
Date: Mon, 02 Mar 2020 17:01:09 +0000
Message-ID: <80599.c593506082@nixpkgs.nixlore.dev>
In-Reply-To: <80599@nixpkgs.nixlore.dev>
References: <80599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80599#issuecomment-593506082
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gsasl` now has a `Segmentation fault` in a test, reproducibly, blocking the channels.  [Example log](https://hydra.nixos.org/build/113833908#tabs-summary). (bisected)   Updating `gsasl` to latest stable (1.8.1) didn't help for me.
