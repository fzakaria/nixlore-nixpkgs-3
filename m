From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disable verbose logging for XServer, fixes #4333
Date: Wed, 17 Dec 2014 19:27:25 +0000
Message-ID: <5346.c67378080@nixpkgs.nixlore.dev>
In-Reply-To: <5346@nixpkgs.nixlore.dev>
References: <5346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5346#issuecomment-67378080
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ wc -l /var/log/X.0.log
61912 /var/log/X.0.log
```

After 20 minutes.

I'd like to merge, people can enable those flags at any time if they wish.
