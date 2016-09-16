From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Janestreet
Date: Fri, 16 Sep 2016 12:53:57 +0000
Message-ID: <18572.c247593100@nixpkgs.nixlore.dev>
In-Reply-To: <18572@nixpkgs.nixlore.dev>
References: <18572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18572#issuecomment-247593100
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the error on darwin: `ppx_core` won’t build with the following message.
```
+ xargs stat -f '%d:%i:%m' < .compiler-libs.common.files > .compiler-libs.common.stats
stat: cannot read file system information for '%d:%i:%m': No such file or directory
```
I have no idea where that comes from.
