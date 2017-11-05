From: "LionNatsu" <LionNatsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mixing incompatible Qt library (version 0x50902) with this library (version 0x50901)
Date: Sun, 05 Nov 2017 10:56:35 +0000
Message-ID: <30551.c341964360@nixpkgs.nixlore.dev>
In-Reply-To: <30551@nixpkgs.nixlore.dev>
References: <30551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30551#issuecomment-341964360
X-GitHub-Login: LionNatsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There must be a plugin which was built with old Qt version.
Do you have core dump file?

`coredumpctl` can show you your core dump 'database'. Find the dump, run `coredumpctl info /path/to/execfile`, you will get a stack trace.

Showing the first few lines of stack trace here will be very helpful to find the broken plugin.
