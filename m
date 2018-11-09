From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: patch missing udev option
Date: Fri, 09 Nov 2018 17:54:21 +0000
Message-ID: <49367.c437441235@nixpkgs.nixlore.dev>
In-Reply-To: <49367@nixpkgs.nixlore.dev>
References: <49367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49367#issuecomment-437441235
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so this PR doesn't fix it for me. After rebooting, permissions on /dev/uinput are back to normal and I can't use the controller. Rebooting certainly has an influence, which isn't very good, but I'm not sure why.
