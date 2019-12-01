From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.containers*: port rest to python
Date: Sun, 01 Dec 2019 16:08:38 +0000
Message-ID: <74761.c560125556@nixpkgs.nixlore.dev>
In-Reply-To: <74761@nixpkgs.nixlore.dev>
References: <74761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74761#issuecomment-560125556
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmilata more like:

```python
machine.succeed(
    "ping -n -c 1 192.168.0.100",
    "ping -n -c 1 fc00::2"
)
```
