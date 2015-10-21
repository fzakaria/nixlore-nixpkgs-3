From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootchart: 0.9 -> 0.14.7; make pybootchartgui available
Date: Wed, 21 Oct 2015 16:34:15 +0000
Message-ID: <10497.c149953834@nixpkgs.nixlore.dev>
In-Reply-To: <10497@nixpkgs.nixlore.dev>
References: <10497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10497#issuecomment-149953834
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worth mentioning systemd-analyze:

```
$ systemd-analyze blame | head
         18.608s munin-node.service
         11.075s jenkins.service
          2.567s systemd-udev-settle.service
          1.734s libvirtd.service
```

It also has a "plot" sub-command, but nothing happened when I tried it. Didn't investigate.
