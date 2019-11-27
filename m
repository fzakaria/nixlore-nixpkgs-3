From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nfs: Allow Kerberized NFS
Date: Wed, 27 Nov 2019 15:09:16 +0000
Message-ID: <73989.c559126594@nixpkgs.nixlore.dev>
In-Reply-To: <73989@nixpkgs.nixlore.dev>
References: <73989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73989#issuecomment-559126594
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of the tests here are OK now. Remaining question are:

- How should `/etc/request-key.conf` be generated? The issues linked above require different lines in this file.
- should `keyutils` be part of the default `systemPackages`?
