From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Drop old ffmpegs
Date: Thu, 02 Feb 2017 13:50:04 +0000
Message-ID: <22372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22372
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ffmpeg 1.x and 0.x aren't maintained anymore.

Things depending on 1.x:

 - accousticFingerprinter
 - baresip
 - freerdpStable

Things depending on 0.10:

 - spotify
 - ultrastardx
 - gst_ffmpeg*

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22372
