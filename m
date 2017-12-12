From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbmuxd service: init
Date: Tue, 12 Dec 2017 10:54:42 +0000
Message-ID: <30518.c351016617@nixpkgs.nixlore.dev>
In-Reply-To: <30518@nixpkgs.nixlore.dev>
References: <30518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30518#issuecomment-351016617
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to do a patch for it (to not require to be run as root) here https://github.com/Infinisil/nixpkgs/commit/33d7f1c34c33b57c8a7cb61c5786bf5c5a079051, but it fails when connecting a device with

```
preflight_worker_handle_device_add: ERROR: Could not connect to lockdownd on device XXXXXXXXXXXXXXXXXXXXXXXXXX, lockdown error -8
```
