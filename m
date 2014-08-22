From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Vym: New Package
Date: Fri, 22 Aug 2014 19:47:51 +0000
Message-ID: <3700.c53111684@nixpkgs.nixlore.dev>
In-Reply-To: <3700@nixpkgs.nixlore.dev>
References: <3700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3700#issuecomment-53111684
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres: FYI, when I run vym it prints stuff like this in the terminal:

```
Flag::load ( "/home/bfo/nixpkgs/flags/freemind/bell.png" ) failed. 
Flag::load ( "/home/bfo/nixpkgs/flags/freemind/bookmark.png" ) failed. 
Flag::load ( "/home/bfo/nixpkgs/flags/freemind/penguin.png" ) failed. 
Flag::load ( "/home/bfo/nixpkgs/flags/freemind/licq.png" ) failed. 
Warning: QCursor: Cannot create bitmap cursor; invalid bitmap(s)
```

That doesn't seem right, does it? Packaging bug?
