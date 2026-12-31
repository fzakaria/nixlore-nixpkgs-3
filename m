From: "joshbmarshall" <joshbmarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Argyllcms udev rules do not work
Date: Thu, 31 Dec 2026 03:10:37 +0000
Message-ID: <201612.c8242676265@nixpkgs.nixlore.dev>
In-Reply-To: <201612@nixpkgs.nixlore.dev>
References: <201612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201612#issuecomment-8242676265
X-GitHub-Login: joshbmarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still fails on recent nixpkgs (23bf328, NixOS 27.05) with ArgyllCMS 3.4.1.

The usb_id and usb-db lines are commented out now, but it looks like the udev checker doesn't ignore comments, so it fails with:

```
usb_id is called in udev rules but not installed by udev
```
