From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beep: can not open device
Date: Wed, 28 Feb 2018 13:49:51 +0000
Message-ID: <31112.c369244558@nixpkgs.nixlore.dev>
In-Reply-To: <31112@nixpkgs.nixlore.dev>
References: <31112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31112#issuecomment-369244558
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`beep` as root in a vtty exits with exit code 0, but doesn't make a sound, but that depends on the rest of the configuration. I might have turned off my pc speaker.

A good solution would use `programs.beep` style configuration. 

beep in my terminal emulator in an X session does what it's supposed to do, it's just that it also outputs the above described text (which is not what one would want to see).
