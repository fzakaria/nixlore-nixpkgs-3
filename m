From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shutdown hangs forever
Date: Thu, 29 May 2014 13:08:55 +0000
Message-ID: <2780.c44529387@nixpkgs.nixlore.dev>
In-Reply-To: <2780@nixpkgs.nixlore.dev>
References: <2780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2780#issuecomment-44529387
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai Here's more info on SysRq: http://en.wikipedia.org/wiki/Magic_SysRq_key
For the task list, you can press t. It gets sent to the kernel log though, which ends up in dmesg on my system so not sure if you will see it at that time.
Also, I have no idea how to send it in virtualbox.
