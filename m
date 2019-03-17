From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localectl fails to find x11 keyboard definitions
Date: Sun, 17 Mar 2019 14:03:59 +0000
Message-ID: <19629.c473668833@nixpkgs.nixlore.dev>
In-Reply-To: <19629@nixpkgs.nixlore.dev>
References: <19629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19629#issuecomment-473668833
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or at least patched to say, "Please enable services.xserver.exportConfiguration" rather than the default, useless, "Failed to open keyboard mapping list. No such file or directory"

**edit** I don't think we should actually change this message, fyi.
