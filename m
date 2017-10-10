From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium build is broken in 17.03 after b27d55b7989a2fe67851ba15cbe360b8818e6675
Date: Tue, 10 Oct 2017 10:55:19 +0000
Message-ID: <30275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30275
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the chromium build is broken now after the security patch b27d55b7989a2fe67851ba15cbe360b8818e6675 and more exactly due to the nss package upgrade.

@vcunat should that be reverted for now ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30275
