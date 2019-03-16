From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsd: init at 0.13.0
Date: Sat, 16 Mar 2019 21:28:26 +0000
Message-ID: <57116.c473594214@nixpkgs.nixlore.dev>
In-Reply-To: <57116@nixpkgs.nixlore.dev>
References: <57116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57116#issuecomment-473594214
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The simplest solution here might just be to disable tests on this package. I notice the `exa` package is already doing that:

```
  # Some tests fail, but Travis ensures a proper build
  doCheck = false;
```
