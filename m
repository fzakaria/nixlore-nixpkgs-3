From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild overwrites existing files in /etc
Date: Mon, 23 Jan 2017 17:57:26 +0000
Message-ID: <22005.c274565618@nixpkgs.nixlore.dev>
In-Reply-To: <22005@nixpkgs.nixlore.dev>
References: <22005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22005#issuecomment-274565618
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Triggering an error isn't so easy, because an equivalent of switch can happen on boot-time, and there it's a much larger problem if you just fail.  It shouldn't be silent in any case.
