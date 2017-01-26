From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Key repeat rate changed
Date: Thu, 26 Jan 2017 06:15:40 +0000
Message-ID: <22164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22164
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pulled in the latest updates for NixOS 16.09, and for some reason my key repeat rate changed. When I hold down a key, characters are repeated much more slowly.

So far I've figured out how to fix it temporarily using `xset`. From some experimentation, `xset r rate 250 50` seems to get it roughly back to what it used to be.

So, two issues/questions here:

1. The fact that the repeat rate spontaneously changed with an update is a bug, right?
2. Is there a NixOS option to explicitly set the repeat rate to make sure I can avoid running into this issue again?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22164
