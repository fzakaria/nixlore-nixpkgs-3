From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Tue, 17 Mar 2020 21:36:09 +0000
Message-ID: <65399.c600312977@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-600312977
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`android-studio (avd)` seems to need this

```
9:29 PM	Emulator: Fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

9:29 PM	Emulator: 

9:29 PM	Emulator: Available platform plugins are: xcb.

9:29 PM	Emulator: ((null):0, (null))

9:29 PM	Emulator: Process finished with exit code 134 (interrupted by signal 6: SIGABRT)
```
