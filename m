From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marktext: 0.16.0-rc.2 -> 0.16.1
Date: Sun, 29 Mar 2020 17:20:44 +0000
Message-ID: <83701.c605669787@nixpkgs.nixlore.dev>
In-Reply-To: <83701@nixpkgs.nixlore.dev>
References: <83701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83701#issuecomment-605669787
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on and runs on my machine.

Opening the file open dialog crashes it for me with

```
(marktext:21502): GLib-GIO-ERROR **: 19:13:11.316: Settings schema 'org.gtk.Settings.FileChooser' does not contain a key named 'show-type-column'
```

but that also happens on the current version (when I on my 19.09 machine start the same `marktext` version from nixpkgs `master`) so I suspect that just happens when trying to run `master` things on my 19.09.
