From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dhcpcd: Add an explicit interfaces option
Date: Tue, 08 Jul 2014 09:56:20 +0000
Message-ID: <3200.c48292986@nixpkgs.nixlore.dev>
In-Reply-To: <3200@nixpkgs.nixlore.dev>
References: <3200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3200#issuecomment-48292986
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main reason for an option like `denyInterfaces` is to allow multiple modules to add to the list of ignored interfaces. That's not easy to do with `extraConfig`.
