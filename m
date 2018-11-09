From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 0.25.2 -> 0.56.12
Date: Fri, 09 Nov 2018 10:13:56 +0000
Message-ID: <49685.c437313800@nixpkgs.nixlore.dev>
In-Reply-To: <49685@nixpkgs.nixlore.dev>
References: <49685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49685#issuecomment-437313800
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that happens with packages from other distros. Here's a list of what may need patching:

```
share/gnome-control-center/default-apps/brave-browser.xml
opt/brave.com/brave/xdg-settings
opt/brave.com/brave/xdg-mime
share/menu/brave-browser.menu
opt/brave.com/brave/default-app-block
```
