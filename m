From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant/ha-ffmpeg: try to use ffmpeg from PATH
Date: Thu, 02 Apr 2020 22:36:31 +0000
Message-ID: <84140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84140
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Home assistant's ONVIF integration uses ha-ffmpeg to run ffmpeg. It fails to find ffmpeg.

It seems like we need to patch ha-ffmpeg to access `${pkgs.ffmpeg}/bin/ffmpeg` instead.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84140
