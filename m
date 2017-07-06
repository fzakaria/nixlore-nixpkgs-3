From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding undetected screen resolution is broken in nixos-unstable
Date: Thu, 06 Jul 2017 11:51:46 +0000
Message-ID: <27168.c313374415@nixpkgs.nixlore.dev>
In-Reply-To: <27168@nixpkgs.nixlore.dev>
References: <27168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27168#issuecomment-313374415
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh okay, for me my system always detected the native resolution.

To check if you use modesetting you could try the following: https://carlosbecker.com/posts/how-to-enable-kms-on-i915-graphiccard-archlinux/
But that will only work if your GPU is a Intel GPU. Do you have a Intel GPU?
