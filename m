From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xautolock service failed to execute locker
Date: Tue, 30 Jan 2018 00:26:06 +0000
Message-ID: <34371.c361434119@nixpkgs.nixlore.dev>
In-Reply-To: <34371@nixpkgs.nixlore.dev>
References: <34371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34371#issuecomment-361434119
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick workaround is to add `/run/wrappers/bin:/run/current-system/sw/bin` to `PATH`, right?
One of the reason that I opened this issue is, I'm curious if `locker = "i3lock -i /path/to/img"` still works for you? If that is the case, there may have something wrong in my NixOS.
