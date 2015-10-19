From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] {lib}mediainfo{-gui}: 0.7.77 -> 0.7.78
Date: Mon, 19 Oct 2015 21:52:24 +0000
Message-ID: <10487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10487
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and run locally.

From the Changelog:

```
Version 0.7.78, 2015-10-02

+ MOV: AVrp CodecID support
+ Video Stored_Width/Stored_Height and Sampled_Width/Sampled_Height
  added (hidden by default)
+ Speed optimization for the parsing of tiny files e.g. JPEG files
+ Option (command line / DLL) --Legacy=0 for disabling some legacy fields
+ Option (command line / DLL) --Output=MAXML, XML with MediaInfo and
  MediaTrace output together, technology preview (not for production)
x MPEG-TS: Teletext and Teletext Subtitle were missing in the menu list
x Chroma subsampling "4:4:4" was sometimes indicated for RGB, which is
  not useful
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10487
base-commit: 48d837f31004f33683df1af1b074ccf547658110
