From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer test: Fix grub extraConfig syntax
Date: Thu, 23 Apr 2020 01:04:43 +0000
Message-ID: <85832.r398691618@nixpkgs.nixlore.dev>
In-Reply-To: <85832@nixpkgs.nixlore.dev>
References: <85832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85832#pullrequestreview-398691618
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It looks right to me.

It would be interesting to know why this was never noticed.

@edolstra in https://github.com/NixOS/nixpkgs/commit/a65b5ec81c699b21fc635ce909332dcda4346027, was the `In the installer test, redirect GRUB output to the serial port.` intended for debugging purposes when something went wrong? Do you know whether it ever worked?

Reviewed-by: nh2 <nh2@users.noreply.github.com>
