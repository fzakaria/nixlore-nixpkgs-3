From: "concatime" <concatime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: External usb mounted only in ro
Date: Mon, 15 Jan 2018 17:00:18 +0000
Message-ID: <12705.c357739277@nixpkgs.nixlore.dev>
In-Reply-To: <12705@nixpkgs.nixlore.dev>
References: <12705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12705#issuecomment-357739277
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My two cents: `ntfs3g` should be added inside `environment.systemPackages` and not within the packages of the user.
