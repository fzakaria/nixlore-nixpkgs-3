From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Device power management tasks
Date: Wed, 12 Nov 2014 15:15:16 +0000
Message-ID: <4951.c62733226@nixpkgs.nixlore.dev>
In-Reply-To: <4951@nixpkgs.nixlore.dev>
References: <4951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4951#issuecomment-62733226
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, checking `/sys/bus/{pci,usb}/devices/*/power/control`, I see that several (USB) devices already have `auto` set. So apparently the kernel already has a notion of which devices should have automatic power management?
