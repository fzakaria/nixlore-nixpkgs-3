From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg Cannot load libcuda.so.1
Date: Thu, 16 Jan 2020 16:50:51 +0000
Message-ID: <77834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77834
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to encode with `ffmpeg -i my_vid.mp4 -c:v h264_nvenc nvenc_test.mp4`, I get the following error:
```
[h264_nvenc @ 0x5e28c0] Cannot load libcuda.so.1
Error initializing output stream 0:0 -- Error while opening encoder for output stream #0:0 - maybe incorrect parameters such as bit_rate, rate, width or height
```

I believe this is a continuation of https://github.com/NixOS/nixpkgs/issues/67780 & https://github.com/NixOS/nixpkgs/pull/67790

cc @ivan

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77834
