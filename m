From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disper: repair missing libXrandr and libX11 dependencies
Date: Mon, 27 Jun 2016 12:00:59 +0000
Message-ID: <16438.c228726254@nixpkgs.nixlore.dev>
In-Reply-To: <16438@nixpkgs.nixlore.dev>
References: <16438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16438#issuecomment-228726254
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With or without this PR, `disper -l` fails with the following error for me:

```
No suitable backend found
```
