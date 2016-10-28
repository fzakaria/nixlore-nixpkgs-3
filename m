From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zcash: init at 1.0.0
Date: Fri, 28 Oct 2016 18:05:32 +0000
Message-ID: <19944.c256988531@nixpkgs.nixlore.dev>
In-Reply-To: <19944@nixpkgs.nixlore.dev>
References: <19944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19944#issuecomment-256988531
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perchance are you getting errors like this:

```
...
2016-10-28 17:47:42 ZcashMiner started
2016-10-28 17:47:42 ZcashMiner started
2016-10-28 17:47:42 ZcashMiner started
2016-10-28 17:47:53 Loading addresses from DNS seeds (could take a while)
2016-10-28 17:48:19 26 addresses found from DNS seeds
2016-10-28 17:48:19 dnsseed thread exit
2016-10-28 17:48:19 connect() to 82.76.162.247:8233 failed after select(): Connection refused (111)
2016-10-28 17:48:42 connect() to 107.170.207.39:8233 failed after select(): Connection refused (111)
2016-10-28 17:52:39 connect() to 82.76.162.247:8233 failed after select(): Connection refused (111)
2016-10-28 17:59:14 socket recv error Connection reset by peer (104)
2016-10-28 17:59:27 connect() to 107.170.207.39:8233 failed after select(): Connection refused (111)
2016-10-28 18:04:03 connect() to 82.76.162.247:8233 failed after select(): Connection refused (111)
```
