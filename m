From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: use system zlib, fix guile support
Date: Thu, 26 Nov 2015 19:19:51 +0000
Message-ID: <11278.c159979634@nixpkgs.nixlore.dev>
In-Reply-To: <11278@nixpkgs.nixlore.dev>
References: <11278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11278#issuecomment-159979634
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds good to me, I am still sad that the build system of gdb does not allow us to build `guile` and `python` scripting languages as extensions which would be `ldopen`, as this would have avoided the necessary dependency on `guile`.
