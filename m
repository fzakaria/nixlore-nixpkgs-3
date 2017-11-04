From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS question: How is NIXOS_EXTRA_MODULE_PATH meant to work?
Date: Sat, 04 Nov 2017 14:12:46 +0000
Message-ID: <30376.c341899927@nixpkgs.nixlore.dev>
In-Reply-To: <30376@nixpkgs.nixlore.dev>
References: <30376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30376#issuecomment-341899927
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just look at the code, and the earliest version using the environment variable probably never worked because this would imply getting a list out of an environment variable, which returns a string.

The example I gave was just a way to show that if you have a the ability to load a single module, then you can load any number of modules that you want.
