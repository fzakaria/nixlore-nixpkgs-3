From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error building xmonad-extras after 4e7fdb3fa6c
Date: Wed, 19 Dec 2018 13:50:27 +0000
Message-ID: <52516.c448602986@nixpkgs.nixlore.dev>
In-Reply-To: <52516@nixpkgs.nixlore.dev>
References: <52516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52516#issuecomment-448602986
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume that `xmonad-extras` doesn't cope with `alsa-mixer 0.3.x`. @mdorman has suggested a fix upstream in https://github.com/xmonad/xmonad-extras/pull/19/commits/7bc3d9d595842f1c9fa1d7af315ec843068eced0, but it hasn't been merged yet.
