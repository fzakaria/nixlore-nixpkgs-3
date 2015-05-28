From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpv: refactor & fix youtube-dl support
Date: Thu, 28 May 2015 13:40:22 +0000
Message-ID: <8040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8040
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu 
I got the youtube-dl support for mpv cleaned up, along with some other cleanup to youtube-dl and mpv in this PR, #8038 & #8039.  I will still have to add a fix for ffmpeg-full to use samba's version of gnutls at some point soon to completely resolve this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8040
base-commit: 08b5686cd768f6401c69915fa35a58e0f33dab0b
