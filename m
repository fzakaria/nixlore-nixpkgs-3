From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: Fix broken glfw fork issue
Date: Thu, 17 Oct 2019 00:54:56 +0000
Message-ID: <71233.c542950192@nixpkgs.nixlore.dev>
In-Reply-To: <71233@nixpkgs.nixlore.dev>
References: <71233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71233#issuecomment-542950192
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could also pre-fetch the other gitmodules

```
[submodule "dep/nanovg"]
	path = dep/nanovg
	url = https://github.com/memononen/nanovg.git
	ignore = untracked
[submodule "dep/nanosvg"]
	path = dep/nanosvg
	url = https://github.com/memononen/nanosvg.git
	ignore = untracked
[submodule "dep/osdialog"]
	path = dep/osdialog
	url = https://github.com/AndrewBelt/osdialog.git
	ignore = untracked
[submodule "dep/oui-blendish"]
	path = dep/oui-blendish
	url = https://github.com/AndrewBelt/oui-blendish.git
	ignore = untracked
[submodule "dep/rtaudio"]
	path = dep/rtaudio
	url = https://github.com/thestk/rtaudio.git
	ignore = untracked
[submodule "dep/glfw"]
	path = dep/glfw
	url = https://github.com/AndrewBelt/glfw.git
	ignore = untracked
```
