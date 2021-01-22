From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable part of version instead of pname
Date: Fri, 22 Jan 2021 02:37:25 +0000
Message-ID: <68518.c765073501@nixpkgs.nixlore.dev>
In-Reply-To: <68518@nixpkgs.nixlore.dev>
References: <68518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68518#issuecomment-765073501
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The initial issue lists 164 affected issues. Now it seem to be 395.

```
[davidak@gaming:~/code/nixpkgs]$ egrep -R "version.+=.+unstable" pkgs/ | wc -l
395
```

I will look into it.
