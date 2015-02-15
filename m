From: "seagreen" <seagreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PayPal Adaptive Hoops is going to fail tests
Date: Sun, 15 Feb 2015 04:54:58 +0000
Message-ID: <6350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6350
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I just added remote integration tests to [paypal-adaptive-hoops](https://github.com/fanjam/paypal-adaptive-hoops), so you probably want to switch it from running all tests to just `cabal test local`. I would have done it for you, but I couldn't find it in nixpkgs/master and wasn't sure where else to look.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6350
