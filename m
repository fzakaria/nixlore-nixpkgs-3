From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NeuroTools: init at 0.3.1
Date: Fri, 22 Apr 2016 20:00:59 +0000
Message-ID: <14894.c213570227@nixpkgs.nixlore.dev>
In-Reply-To: <14894@nixpkgs.nixlore.dev>
References: <14894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14894#issuecomment-213570227
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you add

```
# Tests are not automatically run
# Many tests fail (using py.test), and some need R
doCheck = false;
```

and could you add yourself as maintainer of this package.
