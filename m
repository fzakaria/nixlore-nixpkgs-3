From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adb: init module
Date: Wed, 02 Nov 2016 15:03:24 +0000
Message-ID: <20015.c257891780@nixpkgs.nixlore.dev>
In-Reply-To: <20015@nixpkgs.nixlore.dev>
References: <20015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20015#issuecomment-257891780
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker it grant permission users of the "adbusers" group to access usb devices related to adb. Those devices are identifies by vendor ids.
This way the command `adb` can be used without root permissions.
