From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Kdepim 16.08
Date: Fri, 18 Nov 2016 21:53:09 +0000
Message-ID: <20531.c261651728@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531#issuecomment-261651728
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed the issues that were raised.

A remaining issue is now that the kmail executable does not have akonadi binaries in its PATH.

When akonadi is started manually, the previously mentioned error about the unobtainable agent type is present again:

```
The Email program encountered a fatal error and will terminate now.
The error was:
Unable to obtain agent type ''.
```
