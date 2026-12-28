From: "steve0-t" <steve0-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helium-bin: init at 0.23.4.1
Date: Mon, 28 Dec 2026 14:00:23 +0000
Message-ID: <605069.c8152708143@nixpkgs.nixlore.dev>
In-Reply-To: <605069@nixpkgs.nixlore.dev>
References: <605069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605069#issuecomment-8152708143
X-GitHub-Login: steve0-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228140023.MHsrkTW3qrg1KUSfMiB2Tb9xpGAXH4gdgj_Q1J3pN54@z>

Hello, did some tests on native aarch64-linux hardware.

Environment:
- Asus Zenbook A16
- Snapdragon X2E-94-100
- NixOS 26.11
- Linux 7.3.6-glymur custom build
- MangoWM (Wayland)
- PR commit c12193ddae9405505744d8f4d71d325cb950081e

Tested:
- package build
- browser launch
- general browsing
- copy/paste to clipboard
- video playback at 4k with audio
- camera and audio recording
- screen-sharing tabs, windows and screen
- file upload and download
- pdf preview
- browser sandbox through firejail

Also did some performance testing so if you want I can share the results.
No packaging-related issues encountered.
Generally did not encounter any issues as well.
