From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document conventions around environment.systemPackages
Date: Sat, 23 Jan 2016 19:54:38 +0000
Message-ID: <12575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12575
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed many services automatically adding packages to `environment.systemPackages` and it feels kind of weird to me. I don't know if there's an intentional convention here (couldn't find any guidelines in document), but it seems strange to me to do that.

So basically, is it sensible for us to keep doing that? If so, let's document it and why. If not, let's document that and remove all the undesired `systemPackages` from current services.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12575
