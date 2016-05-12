From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem viewing H264 videos in Firefox
Date: Thu, 12 May 2016 12:53:44 +0000
Message-ID: <15408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15408
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

H264 videos in web pages are replaced by an error message:

```
No video with supported format and MIME type found
```
### Steps to reproduce
- switch to nixos-unstable-small (currently 6054c9f217a8db8219d5a63bcb2c275bc13962f0)
- go to http://www.quirksmode.org/html5/tests/video.html
- you should see the above error message instead of the H264/mp4 video
## Technical details
- System: NixOS: 16.09.git.94ee1b7 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09.git.94ee1b7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15408
