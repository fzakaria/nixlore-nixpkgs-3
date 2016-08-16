From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd can't boot system without video out (stage-1-init dies)
Date: Tue, 16 Aug 2016 12:31:38 +0000
Message-ID: <17765.c240087750@nixpkgs.nixlore.dev>
In-Reply-To: <17765@nixpkgs.nixlore.dev>
References: <17765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17765#issuecomment-240087750
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that dmesg from the manually modified initrd? It's not getting loaded:

```
[    0.308655] Unpacking initramfs...
[    0.311307] Initramfs unpacking failed: no cpio magic
[    0.334630] Freeing initrd memory: 4272K (c76ec000 - c7b18000)
```
