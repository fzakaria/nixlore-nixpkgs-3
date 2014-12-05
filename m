From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: youtube-dl missing ffprobe and/or avprobe
Date: Fri, 05 Dec 2014 19:07:07 +0000
Message-ID: <5236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5236
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to download youtube videos with the --extract-audio option of youtube-dl, it gives the following error apparently while trying to encode the audio:

ERROR: ffprobe or avprobe not found. Please install one.

It is still able to extract the m4a audio with the -i "ignore errors" option. I'll look into fixing this once my final exams are over.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5236
