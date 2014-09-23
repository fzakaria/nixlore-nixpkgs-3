From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fail if patch in "patches" does not exist
Date: Tue, 23 Sep 2014 06:32:10 +0000
Message-ID: <4175.c56480854@nixpkgs.nixlore.dev>
In-Reply-To: <4175@nixpkgs.nixlore.dev>
References: <4175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4175#issuecomment-56480854
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
patching script interpreter paths
./build-mpv: interpreter directive changed from "/bin/bash" to "/nix/store/mkgzispcfvqi8z65wjngkw8zdf0v15n4-bash-4.2-p47/bin/bash  "
make flags: SHELL=/nix/store/mkgzispcfvqi8z65wjngkw8zdf0v15n4-bash-4.2-p47/bin/bash    
The project was not configured: run "waf configure" first!
```

is what comes up in my log FTR but then it proceeds to configure and build anyway. We should probably open a separate issue.
