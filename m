From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip: "ImportError: No module named hpmudext"
Date: Sun, 27 Jan 2013 18:59:40 +0000
Message-ID: <279.c12759160@nixpkgs.nixlore.dev>
In-Reply-To: <279@nixpkgs.nixlore.dev>
References: <279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279#issuecomment-12759160
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another interesting effect: when running the hp-\* tools as root, I get the following error:

```
# hp-setup 
/nix/store/vpp6h8l3mzjdn5paziz31vk52pg73635-coreutils-8.15/bin/env: python: No such file or directory
```

(I only have python installed in my user environment otherwise, not for root.)
