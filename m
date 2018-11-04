From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bashdb: 4.4-0.94 -> 4.4-1.0.0
Date: Sun, 04 Nov 2018 16:01:54 +0000
Message-ID: <49754.c435681757@nixpkgs.nixlore.dev>
In-Reply-To: <49754@nixpkgs.nixlore.dev>
References: <49754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49754#issuecomment-435681757
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I test this? When I run:

```
$ echo 'echo foo' > foo.sh
$ bashdb ./foo.sh
```

it just hangs
