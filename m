From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: some drivers have problems with llvm-3.7
Date: Fri, 11 Dec 2015 15:25:51 +0000
Message-ID: <11467.c163963083@nixpkgs.nixlore.dev>
In-Reply-To: <11467@nixpkgs.nixlore.dev>
References: <11467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11467#issuecomment-163963083
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry something wrong is happening now and then. My last try should be more clear as follows:

```
# systemctl start dev-vboxguest.device
(hang...)
# modprobe vboxguest
# systemctl status dev-vboxguest.device
(active, works)
```

So starting `dev-vboxguest.device` does not load the module automatically.
