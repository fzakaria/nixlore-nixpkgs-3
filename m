From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Sat, 21 Mar 2020 12:05:48 +0000
Message-ID: <75827.c602034947@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-602034947
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment the build fails for me with 

```
Unable to checkout 6aaaa4754fe2a7467c5f0584648ba47482caad7d from https://github.com/pytorch/fbgemm.
```

More info about the cause can be found here https://github.com/pytorch/pytorch/issues/35149
