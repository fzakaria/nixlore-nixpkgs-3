From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fonts.fonts requires a reboot
Date: Tue, 28 Jul 2015 13:36:52 +0000
Message-ID: <9027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9027
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I added japanese fonts to `fonts.fonts` it took a reboot to display the new glyphs (instead of just boxes). An xserver restart might be enough, though I didn’t try that.

Update: The specific program was chromium, I don’t know which other programs were affected.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9027
