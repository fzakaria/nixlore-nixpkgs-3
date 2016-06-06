From: "D01B0EB" <D01B0EB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail [Error: the sandbox is not setuid root]
Date: Mon, 06 Jun 2016 08:45:04 +0000
Message-ID: <15970.c223900907@nixpkgs.nixlore.dev>
In-Reply-To: <15970@nixpkgs.nixlore.dev>
References: <15970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15970#issuecomment-223900907
X-GitHub-Login: D01B0EB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!
I guess you made a typo. `--nosound` is correct.

So, with --nosound is working. But I need sound for Skype and browsers. I had check  /etc/pulse/client.conf and no something strange found. It's contans two rows and seems are correct:

```
autospawn=yes
daemon-binary=/nix/store/qd1cgpzs3hpa185vhc9hmg4xjflc0852-pulseaudio-8.0/bin/pulseaudio
```

Could you check your pulse client config?
Thanks.
