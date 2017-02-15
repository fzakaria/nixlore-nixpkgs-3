From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS taskserver module seems completely broken
Date: Wed, 15 Feb 2017 21:59:49 +0000
Message-ID: <22846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22846
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to use the NixOS taskserver module from the current `master` branch and I could not make it work, neither using automatically generated certificates nor using manually generated ones. I've found that the NixOS module contains some glaring issues (i.e. attempts at manual keying would not even evaluate), and now I am confused because clearly a lot of thought and effort has gone into this code at some point. So I wonder: is anyone still using this code? Can someone else confirm that this module might be broken? Or am I just doing something wrong?

Cc: @ericsagnes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22846
