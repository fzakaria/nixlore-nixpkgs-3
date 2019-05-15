From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saleae-logic: 1.2.10 -> 1.2.28
Date: Wed, 15 May 2019 15:06:42 +0000
Message-ID: <53844.c492694795@nixpkgs.nixlore.dev>
In-Reply-To: <53844@nixpkgs.nixlore.dev>
References: <53844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53844#issuecomment-492694795
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to start for me:

```
/nix/store/qii77f2aqakzgdb6i1wlmsflp1k8qllr-saleae-logic-1.2.28/Logic: error while loading shared libraries: libGL.so.1: cannot open shared object file: No such file or directory
```

(Doing the same on master branch works fine.)
