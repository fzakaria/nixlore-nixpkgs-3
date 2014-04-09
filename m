From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gst-plugins-bad: build with fluidsynth
Date: Wed, 09 Apr 2014 07:57:29 +0000
Message-ID: <2180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2180
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

usage:
`gst-launch-1.0 filesrc location=x.mid ! midiparse ! fluiddec soundfont=x.sf2 ! audioconvert ! alsasink`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2180
base-commit: fccf05921629c2a70b674aa2cb986e8752709cfc
