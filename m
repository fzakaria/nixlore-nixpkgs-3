From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kernel: support shellHook when defining kernel
Date: Wed, 17 Oct 2018 11:09:37 +0000
Message-ID: <48616.c430586755@nixpkgs.nixlore.dev>
In-Reply-To: <48616@nixpkgs.nixlore.dev>
References: <48616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48616#issuecomment-430586755
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

or one can use 
```
  }).overrideAttrs (oa: {
    shellHook = ''
      touch .scmversion
      echo "hello boss"
    '';
  })
  ;
```
closing...
