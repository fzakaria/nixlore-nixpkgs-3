From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] plymouth: attempt to make flicker-free
Date: Sat, 26 Dec 2020 20:37:26 +0000
Message-ID: <84158.c751393766@nixpkgs.nixlore.dev>
In-Reply-To: <84158@nixpkgs.nixlore.dev>
References: <84158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84158#issuecomment-751393766
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a difference. https://youtu.be/wHbl62EgrlE

The stage1 text is still shown, then a black screen, and after 20 seconds i see the lightdm login.

i'm using Pantheon desktop
EFI systemd-boot
no disk encryption

should i test on a system with disk encryption? or still too early to test?
