From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: 0.91.4 -> 0.92.2
Date: Fri, 03 May 2019 14:01:06 +0000
Message-ID: <60217.c489105544@nixpkgs.nixlore.dev>
In-Reply-To: <60217@nixpkgs.nixlore.dev>
References: <60217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60217#issuecomment-489105544
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, I'm using

```
let                                                      
  unstable = import (builtins.fetchTarball {
     url = https://github.com/dotlambda/nixpkgs/archive/home-assistant-0.92.tar.gz;
  }) {};                           
in 
services.home-assistant.package = unstable.home-assistant
```

anyways I will double check.
