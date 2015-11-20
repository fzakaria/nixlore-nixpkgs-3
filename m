From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MOC: (81!) Resampling not supported!
Date: Fri, 20 Nov 2015 12:14:36 +0000
Message-ID: <11169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11169
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When use `mocp` over `jack` it can't change sample rate. Should use `libresamplerate` for this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11169
