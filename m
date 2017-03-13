From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unclutter-xfixes.service: wantedBy default.target:
Date: Mon, 13 Mar 2017 15:24:52 +0000
Message-ID: <23841.c286141129@nixpkgs.nixlore.dev>
In-Reply-To: <23841@nixpkgs.nixlore.dev>
References: <23841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23841#issuecomment-286141129
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how vanilla `unclutter` handles it:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/unclutter.nix#L60
