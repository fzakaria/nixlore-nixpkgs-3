From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manylinux packages for Python
Date: Thu, 21 Nov 2019 17:20:19 +0000
Message-ID: <73866.c557186656@nixpkgs.nixlore.dev>
In-Reply-To: <73866@nixpkgs.nixlore.dev>
References: <73866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73866#issuecomment-557186656
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to also edit the interpreters so that they say they are "manylinux" compliant

```
  echo "manylinux1_compatible=True" >> $out/lib/${libPrefix}/_manylinux.py
```
