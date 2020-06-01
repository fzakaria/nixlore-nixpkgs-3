From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos boot doc: document boot.debug1devices
Date: Mon, 01 Jun 2020 10:24:47 +0000
Message-ID: <73350.c636767922@nixpkgs.nixlore.dev>
In-Reply-To: <73350@nixpkgs.nixlore.dev>
References: <73350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73350#issuecomment-636767922
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jakobrs so what would you propose for the text
```
      Like <literal>boot.debug1devices</literal>, but continues stage1 until <literal>neededForBoot</literal> file systems are mounted.
      This may help with e.g. [making the keyboard work].
```
Does debug1mounts go further than debug1devices?
