From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 1.8.5 -> 1.8.6
Date: Sat, 08 Oct 2016 03:23:40 +0000
Message-ID: <19320.c252399557@nixpkgs.nixlore.dev>
In-Reply-To: <19320@nixpkgs.nixlore.dev>
References: <19320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19320#issuecomment-252399557
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin, the vagrant project embeds a whole bunch of ruby gems instead of using the normal channels. From the installation guide:

```
Vagrant 1.0.x had the option to be installed as a RubyGem. 
This installation method is no longer supported.
```
