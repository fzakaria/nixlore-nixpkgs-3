From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse: /dev/fuse should have fuse group
Date: Tue, 09 Sep 2014 12:26:07 +0000
Message-ID: <4011.c54961151@nixpkgs.nixlore.dev>
In-Reply-To: <4011@nixpkgs.nixlore.dev>
References: <4011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4011#issuecomment-54961151
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system it's `crw------- 1 root root 10, 229 Sep  9 12:46 /dev/fuse`, but I just noticed that I might be able to add it to the `services.udev.packages` set, to make sure the provided rules file is added to `/etc`. Will try that first.
