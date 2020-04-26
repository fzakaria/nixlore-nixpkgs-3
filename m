From: "amanjeev" <amanjeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Pkg jetbrains toolbox
Date: Sun, 26 Apr 2020 17:26:36 +0000
Message-ID: <86020.c619590075@nixpkgs.nixlore.dev>
In-Reply-To: <86020@nixpkgs.nixlore.dev>
References: <86020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86020#issuecomment-619590075
X-GitHub-Login: amanjeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started from scratch for jetbrains-toolbox and the binary installs but I get the error 

```
/nix/store/8qjdqvkwsin8l02fasr97ywsqwi4v5nj-jetbrains-toolbox-1.17.6802/jetbrains-toolbox: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory
```

Currently, looking into how can I link to the libz so.
