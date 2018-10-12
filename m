From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive is outdated
Date: Fri, 12 Oct 2018 02:29:27 +0000
Message-ID: <27086.c429183388@nixpkgs.nixlore.dev>
In-Reply-To: <27086@nixpkgs.nixlore.dev>
References: <27086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27086#issuecomment-429183388
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickHu, @7c6f434c: this patch seems good usable [7aa1404](https://github.com/NixOS/nixpkgs/commit/7aa140488aa3e3c3557cafa1bda0ad8f3bad5aef) – can you test `repstopdf` in your use cases, to be surer?

The `repstopdf` created this way worked on our end. However the check for `epstopdf` being a symlink seems to fail.
