From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam + Pulseaudio: Failed to connect to the context. Error: Connection refused
Date: Fri, 15 Jan 2016 13:38:00 +0000
Message-ID: <12406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12406
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no sound in steam or any games started with it. There is a 
`Failed to connect to the context.  Error: Connection refused`
error in my [steam output](https://gist.github.com/anonymous/dfad742e8e7725cc3499) but I can't find out what exactly is wrong.

Here is my [system config](https://gogs.xndr.de/philipp/nixos-config). On top of that I'm using the [libc++ workaround](https://github.com/NixOS/nixpkgs/pull/12404).

**edit:** Linked the right steam log.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12406
