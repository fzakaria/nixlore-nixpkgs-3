From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard backlight doesn't work
Date: Mon, 15 Apr 2019 07:26:09 +0000
Message-ID: <59421.c483138116@nixpkgs.nixlore.dev>
In-Reply-To: <59421@nixpkgs.nixlore.dev>
References: <59421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59421#issuecomment-483138116
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no mention of a keyboard backlight in that list. Either you're missing a kernel module or Linux doesn't support your keyboard's backlight. Try `lspci` and see if there's something that looks like it could be a keyboard backlight. Basically, more details about the hardware are needed in order to potentially match it to a Linux kernel module.
