From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixtools.modprobe: fix
Date: Thu, 12 Apr 2018 16:24:20 +0000
Message-ID: <38860.c380864326@nixpkgs.nixlore.dev>
In-Reply-To: <38860@nixpkgs.nixlore.dev>
References: <38860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38860#issuecomment-380864326
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding Linux-only commands to `unixtools` somewhat defeats the purpose of `unixtools`: it becomes easy again to write something Linux-only without explicitly specifying it.
