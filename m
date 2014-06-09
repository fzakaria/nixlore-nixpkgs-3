From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option not recognizing local changed options
Date: Mon, 09 Jun 2014 17:07:14 +0000
Message-ID: <2877.c45516030@nixpkgs.nixlore.dev>
In-Reply-To: <2877@nixpkgs.nixlore.dev>
References: <2877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2877#issuecomment-45516030
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure to understand what you mean by "missing a -l switch"?
nixos-option introspects the default configuration file and extract & format annotations left behind by the module system.  If the module is not imported, nixos-option will not find it.

Do you have a specific command line which is not working as expected? What is the current output, and the expected one?
