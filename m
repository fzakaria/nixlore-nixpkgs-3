From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support user-data in minimal ISO image (Was: Add cloud-init service to minimal ISO)
Date: Mon, 25 May 2020 21:06:50 +0000
Message-ID: <39076.c633716399@nixpkgs.nixlore.dev>
In-Reply-To: <39076@nixpkgs.nixlore.dev>
References: <39076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39076#issuecomment-633716399
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant "I'm not sure if this can be a replacement", as Ignition uses another format for its files, and probably we want to keep support for the `cloud-init` format.

[clearlinux/micro-config](https://github.com/clearlinux/micro-config-drive) also doesn't look too complicated to get working.
