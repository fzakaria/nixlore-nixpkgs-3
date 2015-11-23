From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtile should not use LD_LIBRARY_PATH
Date: Mon, 23 Nov 2015 09:35:15 +0000
Message-ID: <11219.c158887686@nixpkgs.nixlore.dev>
In-Reply-To: <11219@nixpkgs.nixlore.dev>
References: <11219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11219#issuecomment-158887686
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per IRC, this is an `LD_LIBRARY_PATH` problem somewhere. If possible, please try to understand where it's coming from, so we may try to patch it. Closing this, feel free to open another one if you understand which nixos module is mining `LD_LIBRARY_PATH`.
