From: "carlosdagos" <carlosdagos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-shell: init at 0.0.21
Date: Wed, 25 Jul 2018 22:14:11 +0000
Message-ID: <43802.c407913796@nixpkgs.nixlore.dev>
In-Reply-To: <43802@nixpkgs.nixlore.dev>
References: <43802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43802#issuecomment-407913796
X-GitHub-Login: carlosdagos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the build failures were due to some network error?

```
Download error on https://pypi.org/simple/kubernetes/: [Errno -2] Name or service not known -- Some packages may not be found!
```

Still kind of weird that it only succeeded in Darwin 😕
