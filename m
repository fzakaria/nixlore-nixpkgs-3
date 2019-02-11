From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS umount errors during shutdown
Date: Mon, 11 Feb 2019 04:59:25 +0000
Message-ID: <34616.c462220044@nixpkgs.nixlore.dev>
In-Reply-To: <34616@nixpkgs.nixlore.dev>
References: <34616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34616#issuecomment-462220044
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have another configuration now. 
There is only such an error

```
фев 09 22:10:09 elven.pw umount[2381]: umount: /var: target is busy.
фев 09 22:10:09 elven.pw systemd[1]: ^[[0;1;39m^[[0;1;39mvar.mount: Mount process exited, code=exited status=32
фев 09 22:10:09 elven.pw systemd[1]: ^[[0;1;39mFailed unmounting /var.
```
