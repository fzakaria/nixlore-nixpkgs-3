From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Device power management tasks
Date: Wed, 12 Nov 2014 15:16:14 +0000
Message-ID: <4951.c62733402@nixpkgs.nixlore.dev>
In-Reply-To: <4951@nixpkgs.nixlore.dev>
References: <4951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4951#issuecomment-62733402
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably also better to set `auto` from a udev rule rather than a one-shot systemd service, in order to handle hot-plugged hardware.
