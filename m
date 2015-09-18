From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add synaptics options for palm detection and scroll speed
Date: Fri, 18 Sep 2015 10:39:31 +0000
Message-ID: <9913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9913
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds three synaptics options:
- `palmMinWidth`
- `palmMinZ`
- `scrollDelta`

`palmMinWidth` and `palmMinZ` configure palm detection. (There's already an option to enable palm detection, but not to configure it.) `scrollDelta` controls speed of scrolling.

Caveat: This is my first time contributing, and I have not tested this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9913
base-commit: e45e777c373c14b744b2940d806cf02dad84b42f
