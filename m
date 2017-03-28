From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Tue, 28 Mar 2017 16:50:38 +0000
Message-ID: <24172.c289833219@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-289833219
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just successfully booted 65593e6 on my hardware (intel graphics).

Can you confirm the acl on this file:
```
ls -al /dev/dri/card0
crw-rw----+ 1 root video 226, 0 Mar 28 18:45 /dev/dri/card0
```
