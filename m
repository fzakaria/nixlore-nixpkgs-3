From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.secretstorage: 3.1.0 -> 3.1.1
Date: Mon, 18 Mar 2019 16:11:02 +0000
Message-ID: <57857.c473981731@nixpkgs.nixlore.dev>
In-Reply-To: <57857@nixpkgs.nixlore.dev>
References: <57857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57857#issuecomment-473981731
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog says:
```
SecretStorage 3.1.1, 2019-01-24
===============================

 * Fixes TypeError with cryptography 2.5.
  Thanks Zach Hoffman for the pull request!
```

So yes, let's backport.

https://github.com/mitya57/secretstorage/commit/a7fba9a3adad203eac01d2e3936bcc94764eb5e2
