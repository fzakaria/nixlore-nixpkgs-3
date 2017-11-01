From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS EBS AMI has a default root filesystem size that's uncomfortably small
Date: Wed, 01 Nov 2017 19:52:23 +0000
Message-ID: <22211.c341220545@nixpkgs.nixlore.dev>
In-Reply-To: <22211@nixpkgs.nixlore.dev>
References: <22211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22211#issuecomment-341220545
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, after the EBS resize finished, I tried this and it doesn't seem to have any effect.

```
# resize2fs /dev/disk/by-label/nixos
resize2fs 1.43.4 (31-Jan-2017)
The filesystem is already 786171 (4k) blocks long.  Nothing to do!
```
