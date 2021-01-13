From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Get rid of systemConfig kernel parameter
Date: Wed, 13 Jan 2021 15:49:58 +0000
Message-ID: <60256.c759537265@nixpkgs.nixlore.dev>
In-Reply-To: <60256@nixpkgs.nixlore.dev>
References: <60256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60256#issuecomment-759537265
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp are you still interested in this?
Somebody else should look over this as well, but I think apart from removing the corresponding line in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/init-script/init-script-builder.sh#L52, this change should be fine.
