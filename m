From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc fails to build on OS X
Date: Thu, 15 Sep 2016 22:48:54 +0000
Message-ID: <16806.c247476525@nixpkgs.nixlore.dev>
In-Reply-To: <16806@nixpkgs.nixlore.dev>
References: <16806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16806#issuecomment-247476525
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp It compiles fine if you have the "Command Line Tools" installed. If you don't (which includes Hydra), it fails with 

```
The directory that should contain system headers does not exist:
  /usr/include
```

I've got it working in #18327 but it's not a very elegant solution.
