From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss: fix directory permissions
Date: Tue, 17 Apr 2018 09:21:19 +0000
Message-ID: <39043.c381916893@nixpkgs.nixlore.dev>
In-Reply-To: <39043@nixpkgs.nixlore.dev>
References: <39043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39043#issuecomment-381916893
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The uid seems to be correct for me, and also the directories are all in `/var/lib/tt-rss` here.  What configuration options have you set?
```
[root@ttrss:~]# ls /var/lib/tt-rss/feed-icons/ -l
total 516
-rwxr-xr-x 1 ttrss nogroup   318 Jun 19  2016 10.ico
-rwxr-xr-x 1 ttrss nogroup  3638 Jun 19  2016 11.ico
-rwxr-xr-x 1 ttrss nogroup 22801 Jun 19  2016 13.ico
...
```
