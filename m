From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidsdk: Re-add emulator
Date: Sun, 11 Nov 2018 00:43:41 +0000
Message-ID: <49515.c437633779@nixpkgs.nixlore.dev>
In-Reply-To: <49515@nixpkgs.nixlore.dev>
References: <49515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49515#issuecomment-437633779
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I can, but I think it might still need a bit more work.  There's this error when starting the emulator:

```
ERROR: resizing partition failed to launch /nix/store/gw8sj81sp6wyby2xqa64jyw7z8b492nh-android-sdk-26.1.1/libexec/emulator/bin64/e2fsck
```

Which is probably just more missing elf patches.

Also the SDK reports that the emulator is out of date.
