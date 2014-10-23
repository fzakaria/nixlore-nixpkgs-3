From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make QSettings use /run/current-system/sw/etc/xdg instead of /etc/xdg for global settings
Date: Thu, 23 Oct 2014 23:02:50 +0000
Message-ID: <4526.c60322708@nixpkgs.nixlore.dev>
In-Reply-To: <4526@nixpkgs.nixlore.dev>
References: <4526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4526#issuecomment-60322708
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general it's not a good idea to use nixos-related paths. /run/current-system/sw is not less hardcoded than /etc/xdg.
I'd rather accept a patch for qt (should be simple) to always look into XDG_CONFIG_DIRS.
