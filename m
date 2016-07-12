From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: fix systemd dependency
Date: Tue, 12 Jul 2016 08:58:54 +0000
Message-ID: <16879.c231979436@nixpkgs.nixlore.dev>
In-Reply-To: <16879@nixpkgs.nixlore.dev>
References: <16879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16879#issuecomment-231979436
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it works for me:
- Start Ubuntu 16.04 VM in virt-manager
- Select menu "Virtual Machine" -> "Redirect USB device", pick a device
- Watch the device being attached in the guest "journal -f" output (and "lsusb")

This is on master as of today (b5a95b181297da1f2bb720cc0f3338d16a8c4355).

@Shados: Can you provide details about the steps you took, so I can try to reproduce?
