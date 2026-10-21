From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-desktop: init at 26.12.3
Date: Wed, 21 Oct 2026 07:53:51 +0000
Message-ID: <573087.c6310959585@nixpkgs.nixlore.dev>
In-Reply-To: <573087@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087#issuecomment-6310959585
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021075351.VkXty1nGdEc4Keus8ne_tKY3GUl1lryNSUEo2rD16p4@z>

updated this PR and now it doesn't run on both `x86_64-linux` and `aarch64-linux` and `doCheck` overriden to false as I don't have enough resources on my machines to run the tests:

```
$ sable
[1021/095302.287128:ERROR:cef/libcef_dll/libcef_dll2.cc:105] Request for unsupported CEF API version 15200
fish: Job 1, 'sable' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
