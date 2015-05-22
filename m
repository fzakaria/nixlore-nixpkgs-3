From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cannot login via xdmcp
Date: Fri, 22 May 2015 13:06:46 +0000
Message-ID: <7942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7942
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS 14.12
direct cable between 2 PC's.
kdm configured for xdmcp on both ends.
the boxes see each others  hostname
when I select it, get 3 seconds of screen blinks, and am back to the login screen

I can login from debian to nixos just fine. (X -query $IP)
I can also ssh -X from nixos to nixos, but really need a full desktop remotely for my application.

I have not found anything interesting in the logs, but I might have overlooked something.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7942
