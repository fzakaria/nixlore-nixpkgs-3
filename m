From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why isn't Intellij community edition build from source?
Date: Tue, 19 Sep 2023 21:20:22 +0000
Message-ID: <26866.c1726497519@nixpkgs.nixlore.dev>
In-Reply-To: <26866@nixpkgs.nixlore.dev>
References: <26866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26866#issuecomment-1726497519
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Theres also a `libdbm.so` binary there, which I can't find the source of, unless its an [old database thing from oracle](https://docs.oracle.com/cd/E19455-01/806-0632/6j9vm89ha/index.html) or [this random project with 5 stars](https://github.com/libdbm/libdbm)

From commit history, looks to be "**DB**us **m**enu wrapper" https://github.com/JetBrains/intellij-community/tree/master/native/LinuxGlobalMenu
