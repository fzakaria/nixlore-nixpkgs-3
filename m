From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] GNOME: 3.22 -> 3.24
Date: Tue, 08 Aug 2017 23:33:08 +0000
Message-ID: <26879.c321110475@nixpkgs.nixlore.dev>
In-Reply-To: <26879@nixpkgs.nixlore.dev>
References: <26879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26879#issuecomment-321110475
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the segfault which was self-inflicted. Writing this from 

```
$ gnome-shell --version
GNOME Shell 3.24.2
```

but with a number of issues. E.g. all extensions broke, and a number of configuration options aren't being picked up (static work spaces e.g.)
