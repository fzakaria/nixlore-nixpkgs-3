From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: Segmentation fault (core dumped)
Date: Sun, 17 May 2020 14:45:28 +0000
Message-ID: <77460.c629809766@nixpkgs.nixlore.dev>
In-Reply-To: <77460@nixpkgs.nixlore.dev>
References: <77460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77460#issuecomment-629809766
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With some more research I was able to run VirtualBox the following workaround:

```sh
QT_QPA_PLATFORM=xcb VirtualBox
```
