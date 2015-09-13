From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 17:28:50 +0000
Message-ID: <9840.c139897607@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139897607
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
sven@linux-etoq:~/libgl-shim> patchelf --add-needed libX11.so.6 libGL.so.1
stat: No such file or directory
sven@linux-etoq:~/libgl-shim> ls
libGL.so.1
```

Am I supposed to provide an absolute path to `libX11.so.6`?
