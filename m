From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUPS usage with gutenprint should be more straightful
Date: Sun, 26 Oct 2014 23:15:48 +0000
Message-ID: <4680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4680
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current way to install new printers (https://nixos.org/wiki/Printers) is not really the thing user will figure out without a manual, and I think we might try to do better. Maybe add a list of installed PPDs to services.printing or something like that, but I don't really know how CUPS finds or stores PPDs, so I don't know if this really can be made better.
# enhancement please

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4680
