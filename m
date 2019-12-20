From: "jabranham" <jabranham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] nixos/libinput: apply options to all device types
Date: Fri, 20 Dec 2019 00:30:36 +0000
Message-ID: <73785.c567736861@nixpkgs.nixlore.dev>
In-Reply-To: <73785@nixpkgs.nixlore.dev>
References: <73785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73785#issuecomment-567736861
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.xserver.libinput.additionalOptions` no longer seems to work for me. Its docstring says `Additional options for libinput touchpad driver.` I had it set to `''Option "Ignore" "on" ''` to disable the touchpad on my laptop but that no longer does anything.
