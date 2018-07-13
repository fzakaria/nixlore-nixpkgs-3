From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Don't run graphical installer ISOs as root
Date: Fri, 13 Jul 2018 08:15:06 +0000
Message-ID: <42610.c404761312@nixpkgs.nixlore.dev>
In-Reply-To: <42610@nixpkgs.nixlore.dev>
References: <42610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42610#issuecomment-404761312
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Imo this is not at all about security. 
It's about tools like `dolphin` refusing to run as root and catering to that case.

Currently our live media comes without a working file manager.

edit: Also, running a wayland session as root is not possible.
