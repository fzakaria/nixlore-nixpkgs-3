From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-mini-greeter: init at 0.3.2
Date: Sun, 22 Apr 2018 16:23:02 +0000
Message-ID: <39153.c383393493@nixpkgs.nixlore.dev>
In-Reply-To: <39153@nixpkgs.nixlore.dev>
References: <39153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39153#issuecomment-383393493
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice :grin: 

In the `lightdm-mini-greeter` documentation it says:

> If you have multiple Desktop Environments or Window Mangers installed, you can specify the one to start by changing the user-session option as well(look in /usr/share/xsession for possible values).

In my case, although I only have `i3` installed as the window manager `lightdm-mini-greeter` doesn't know to use it and instead simply runs `xterm`. How can/will the desktop environment or window manager be configured with this greeter on NixOS?

Other than that, I'm liking this! Here it is running in a VM built with `nixos-rebuild build-vm`:

![lightdm-mini-greeter](https://user-images.githubusercontent.com/13485450/39097250-c4649a26-4627-11e8-8ed6-e9a29588ea7b.png)
