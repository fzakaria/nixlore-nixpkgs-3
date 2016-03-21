From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools spams the logs
Date: Mon, 21 Mar 2016 14:01:41 +0000
Message-ID: <9262.c199297408@nixpkgs.nixlore.dev>
In-Reply-To: <9262@nixpkgs.nixlore.dev>
References: <9262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9262#issuecomment-199297408
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround is to simply:

```
ln -s /etc/os-release /etc/release
```

I'm aware it goes against anything that NixOS stands for, but if you only have a single/few host(s) it might be a temporary workaround.
