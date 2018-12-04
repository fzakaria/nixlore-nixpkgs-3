From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_latest-libre: update patchset for kernel version
Date: Tue, 04 Dec 2018 11:12:55 +0000
Message-ID: <51403.c444064006@nixpkgs.nixlore.dev>
In-Reply-To: <51403@nixpkgs.nixlore.dev>
References: <51403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51403#issuecomment-444064006
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like a good idea, along with this to find the latest revision.

```console
$ curl https://www.fsfla.org/svn/fsfla/software/linux-libre/releases/tags/ | grep -Eo 'Revision [0-9]+'
```
