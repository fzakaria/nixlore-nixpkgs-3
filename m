From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: Pass `cryptsetup` to allow usage of `systemd-cryptsetup-generator` for `/etc/crypttab`
Date: Mon, 21 Mar 2016 11:43:02 +0000
Message-ID: <14074.c199236916@nixpkgs.nixlore.dev>
In-Reply-To: <14074@nixpkgs.nixlore.dev>
References: <14074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14074#issuecomment-199236916
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure this is a good solution because it will cause us to end up with multiple copies of `systemd` in the system closure, right?
