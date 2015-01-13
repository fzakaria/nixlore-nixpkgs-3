From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] network-manager: update to 1.0.0
Date: Tue, 13 Jan 2015 23:41:19 +0000
Message-ID: <5754.c69844021@nixpkgs.nixlore.dev>
In-Reply-To: <5754@nixpkgs.nixlore.dev>
References: <5754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5754#issuecomment-69844021
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also can't you just use networkmanagerapplet as build input for plugins etc. instead of that libnm-gtk? The plugins derivations are not needed in networkmanagerapplet. Those symlinks are done in nixos and I think should be just removed from this expression, not even commented out.
