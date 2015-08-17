From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HTML5 video display frequently freezes after recent updates
Date: Mon, 17 Aug 2015 20:00:05 +0000
Message-ID: <9304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9304
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using Firefox from 48f49a730ed8a4759f6780899053e702f1f3945b to play Youtube videos. With that version, the video output freezes every couple of seconds until I move my mouse around a bit -- then video resumes. Audio continues all the while; it's just the video display that doesn't update anymore. This happens in both full-screen and embedded mode. Versions of Firefox prior to @wkennington's gstreamer-1 switch didn't have that issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9304
