From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxqt.qterminal segfaults after qt 5.10.1 update
Date: Sat, 03 Mar 2018 10:21:02 +0000
Message-ID: <36160.c370136713@nixpkgs.nixlore.dev>
In-Reply-To: <36160@nixpkgs.nixlore.dev>
References: <36160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36160#issuecomment-370136713
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're correct, after doing the usual qt purge actions, it worked again. I thought for sure the issue was different, because usually you get that "Qt fatal: cannot mix incompatible version" error, but turns out it was that one again.
