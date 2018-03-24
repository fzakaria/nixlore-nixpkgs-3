From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quaternion seems to miss some (runtime) qt dependencies
Date: Sat, 24 Mar 2018 20:48:42 +0000
Message-ID: <37697.c375923856@nixpkgs.nixlore.dev>
In-Reply-To: <37697@nixpkgs.nixlore.dev>
References: <37697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37697#issuecomment-375923856
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah so I installed it in `configuration.nix` and got this:

```
$ quaternion 
Debug:  false
Segmentation fault
```

:angry:
