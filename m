From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beep: can not open device
Date: Thu, 02 Nov 2017 19:31:09 +0000
Message-ID: <31112.c341533202@nixpkgs.nixlore.dev>
In-Reply-To: <31112@nixpkgs.nixlore.dev>
References: <31112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31112#issuecomment-341533202
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check the permissions of the devices. You need to be in the right group for it.
`/dev/tty0` at least is in the tty group and `/dev/vc/0` isn't on my machine.
