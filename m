From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox-bin: 43.0.4 -> 44.0
Date: Wed, 27 Jan 2016 14:38:52 +0000
Message-ID: <12646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12646
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Various security fixes
- Improved warning pages for certificate errors and untrusted connections
- Enable H.264 if system decoder is available
- Enable WebM/VP9 video support on systems that don't support MP4/H.264
- In the animation-inspector timeline, lightning bolt icon next to animations running on the compositor thread
- Support the brotli compression format via HTTPS content-encoding
- Screenshot commands allow user choice of pixel ratio in Developer Tools
- To support unicode-range descriptor for webfonts, font matching under Linux now uses the same font matching code as other platforms
- Firefox has removed support for the RC4 decipher
- Firefox will no longer trust the Equifax Secure Certificate Authority 1024-bit root certificate or the UTN - DATACorp SGC to validate secure website certificates
- Stricter validation of web fonts

https://www.mozilla.org/en-US/firefox/44.0/releasenotes/

This version still use sha256 since sha512 is not supported by nixpkgs yet (#12645).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12646
base-commit: 5b153a1c2cdf0c8c6f4067720bbb2b0ca63f8c6f
