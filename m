From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsodium: 1.0.3 -> 1.0.6
Date: Sun, 25 Oct 2015 18:45:25 +0000
Message-ID: <10458.c150954229@nixpkgs.nixlore.dev>
In-Reply-To: <10458@nixpkgs.nixlore.dev>
References: <10458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10458#issuecomment-150954229
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The travis failure is unrelated:

```
building path(s) ‘/nix/store/8n9xkwpdx7kqsicjx42kq26bys8a3gv2-0.5.2.zip’
 57 8703k   57 5029k    0     0   558k      0  0:00:15  0:00:09  0:00:06  607k
trying https://github.com/rescrv/po6/archive/releases/0.5.2.zip
output path ‘/nix/store/8n9xkwpdx7kqsicjx42kq26bys8a3gv2-0.5.2.zip’ should have sha256 hash
‘14g3ichshnc4wd0iq3q3ymgaq84gjsbqcyn6lri7c7djgkhqijjx’, instead has ‘17grzkh6aw1f68qvkhivbb6vwbm6jd41ysbfn88pypf5lczxrxly’
```
