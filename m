From: "otwieracz" <otwieracz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] znapzend: added
Date: Thu, 24 Mar 2016 19:59:52 +0000
Message-ID: <14045.c200994980@nixpkgs.nixlore.dev>
In-Reply-To: <14045@nixpkgs.nixlore.dev>
References: <14045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14045#issuecomment-200994980
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well - seems to work!

```
$ sudo znapzendztatz
USED    LAST SNAPSHOT       DATASET
3.66G   2016-03-24-200000   odyssey/ROOT
4.26G   2016-03-24-200000   root@pioneer.otwiera.cz:spool/backup/odyssey/ROOT
 903K   2016-03-24-200000   odyssey/etc
4.52M   2016-03-24-200000   root@pioneer.otwiera.cz:spool/backup/odyssey/etc
35.0M   2016-03-24-200000   odyssey/etc/nixos
69.0M   2016-03-24-200000   root@pioneer.otwiera.cz:spool/backup/odyssey/etc/nixos
2.32G   2016-03-24-200000   odyssey/home
2.41G   2016-03-24-200000   root@pioneer.otwiera.cz:spool/backup/odyssey/home
2.05G   2016-03-24-200000   odyssey/var
2.04G   2016-03-24-200000   root@pioneer.otwiera.cz:spool/backup/odyssey/var
```
