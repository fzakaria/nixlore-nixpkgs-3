From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of webkitgtk24
Date: Thu, 08 Feb 2018 17:28:23 +0000
Message-ID: <18312.c364186750@nixpkgs.nixlore.dev>
In-Reply-To: <18312@nixpkgs.nixlore.dev>
References: <18312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18312#issuecomment-364186750
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's close.  Webkit 2.4 is unusable unless you explicitly disable security check; that seems fair, and it's up to packages using this to choose (update).
