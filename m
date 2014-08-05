From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make pulseaudio optional for fluidsynth
Date: Tue, 05 Aug 2014 02:40:27 +0000
Message-ID: <3466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3466
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fluidsynth allows pulseaudio (and many other things) to be optional. It'd be great if we could turn off pulseaudio. `mpd` package should also be ammended to pass through its own `pulseaudioSupport` flag to it: currently even if pulseaudioSupport is set to false for mpd, it gets pulled in by fluidsynth anyway

cc fluidsynth package maintainers @cillianderoiste and @lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3466
