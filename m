From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome 3.22 breakage / feedback
Date: Thu, 01 Dec 2016 20:30:37 +0000
Message-ID: <19896.c264286002@nixpkgs.nixlore.dev>
In-Reply-To: <19896@nixpkgs.nixlore.dev>
References: <19896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19896#issuecomment-264286002
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `-terminate` [option](https://github.com/nixos/nixpkgs/blob/81adb91c40d553b0b55a9f4889ce3fa472bb3a86/nixos/modules/services/x11/xserver.nix#L551) must also be removed. I have no idea how to fix it.
