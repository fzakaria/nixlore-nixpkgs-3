From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Package_hsphfpd_&_pali=E2=80=99s_pulseaudio_patches?=
Date: Fri, 15 May 2020 21:54:21 +0000
Message-ID: <87910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87910
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
It would be nice to have hsphfpd and PulseAudio variant that includes support for hsphfpd and patchset from: https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/merge_requests/288

This should allow, among other things, to control the system volume from headphones.

Relevant issue:

* https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/issues/722

Other interesting patches are:

* Improved codecs: https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/merge_requests/227
* https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/merge_requests/254#note_479030
* absolute volume: https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/merge_requests/239#note_479656

**Metadata**

* homepage URL: https://github.com/pali/hsphfpd-prototype
* license: confirmed via IRC: “for my perl projects I'm using standard perl license, see: <https://dev.perl.org/licenses/>”
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87910
