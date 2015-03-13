From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ceph error
Date: Fri, 13 Mar 2015 14:54:22 +0000
Message-ID: <6773.c79012256@nixpkgs.nixlore.dev>
In-Reply-To: <6773@nixpkgs.nixlore.dev>
References: <6773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6773#issuecomment-79012256
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lsmod | grep ceph` gives me

```
ceph                  148666  0 
libceph               126803  1 ceph
libcrc32c               1018  1 libceph
fscache                35445  1 ceph
```

And ceph fails for the same
`failed to load ceph kernel module (127)`
