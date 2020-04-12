From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot live cd
Date: Sun, 12 Apr 2020 17:35:26 +0000
Message-ID: <6265.c612650368@nixpkgs.nixlore.dev>
In-Reply-To: <6265@nixpkgs.nixlore.dev>
References: <6265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6265#issuecomment-612650368
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this issue last night.  I can reproduce this problem when trying to boot the NixOS ISO (19.09 or 20.03 beta) from a USB thumbdrive on a USB 3 port in a System76 Gazelle laptop.  However, if I use the same USB thumbdrive (version 2 or 3) in a USB 2 port on the same machine, then there is no issue.
