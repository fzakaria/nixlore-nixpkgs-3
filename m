From: "zeme-wana" <zeme-wana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix root volume resizing on EC2 KVM instances (M5, C5, etc)
Date: Fri, 20 Jul 2018 11:08:03 +0000
Message-ID: <39164.c406569353@nixpkgs.nixlore.dev>
In-Reply-To: <39164@nixpkgs.nixlore.dev>
References: <39164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39164#issuecomment-406569353
X-GitHub-Login: zeme-wana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May we have an estimate for when the new AMIs will be published? I tried to build them myself (on NixOS 18.03) with [create-amis.sh](https://nixos.wiki/wiki/Install_NixOS_on_Amazon_EC2), but it crashes with 
```
error: attribute 'version' in selection path 'lib.version' not found
```
