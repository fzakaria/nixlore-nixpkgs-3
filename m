From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dwarf Fortress: DFHack not launching automatically, loading to black screen
Date: Tue, 26 Feb 2019 05:09:08 +0000
Message-ID: <56013.c467297408@nixpkgs.nixlore.dev>
In-Reply-To: <56013@nixpkgs.nixlore.dev>
References: <56013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56013#issuecomment-467297408
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue goes away with the following override:
```
dwarf-fortress-packages.dwarf-fortress-full.override (o: { enableTWBT = false; })
```
