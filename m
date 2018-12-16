From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltrator : init at 2.3
Date: Sun, 16 Dec 2018 19:02:06 +0000
Message-ID: <52021.c447667323@nixpkgs.nixlore.dev>
In-Reply-To: <52021@nixpkgs.nixlore.dev>
References: <52021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52021#issuecomment-447667323
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would try

```
git reset --hard master
curl -L https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/52021.diff | git apply
```

Then add, commit, and force push.
