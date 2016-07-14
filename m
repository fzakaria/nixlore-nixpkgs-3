From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: journalctl refuses to read user logs
Date: Thu, 14 Jul 2016 13:12:29 +0000
Message-ID: <16954.c232661209@nixpkgs.nixlore.dev>
In-Reply-To: <16954@nixpkgs.nixlore.dev>
References: <16954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16954#issuecomment-232661209
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
strace -ff -e open journalctl --user-unit foo 2>&1 | sprunge
```

http://sprunge.us/ABKM

The immediate cause is obvious, but why..?
