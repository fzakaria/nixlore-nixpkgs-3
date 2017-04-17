From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hid_apple kernel module parameters not working
Date: Mon, 17 Apr 2017 04:44:44 +0000
Message-ID: <20906.c294404136@nixpkgs.nixlore.dev>
In-Reply-To: <20906@nixpkgs.nixlore.dev>
References: <20906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20906#issuecomment-294404136
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, it's probably that the driver is being loaded as part of initrd and therefore the module options are not yet available.
