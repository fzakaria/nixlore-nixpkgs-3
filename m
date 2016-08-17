From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skrooge2: init at 2.4.0
Date: Wed, 17 Aug 2016 11:39:08 +0000
Message-ID: <17796.c240386848@nixpkgs.nixlore.dev>
In-Reply-To: <17796@nixpkgs.nixlore.dev>
References: <17796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17796#issuecomment-240386848
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package itself compiles fine, but running the application gets the following message:

```
##WARNING:This application can not run correctly because the SQLCipher version of the system (3.13.0) is not aligned with the SQLCipher version embedded in Qt (3.8.4.3).
You should rebuild Qt with the option -system-sqlite.
```

Could anyone let me know how to handle this?

cc @bbenoist @qknight @ttuegel
