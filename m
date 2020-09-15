From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson no longer able to pick up Boost
Date: Tue, 15 Sep 2020 09:45:03 +0000
Message-ID: <86131.c692603030@nixpkgs.nixlore.dev>
In-Reply-To: <86131@nixpkgs.nixlore.dev>
References: <86131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86131#issuecomment-692603030
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting the two environment variables still seems to be not enough: 

```
Run-time dependency Boost (found: chrono, filesystem, program_options, system, thread | missing: python3) found: NO
```
despite having 
```
    boost = boost.override { enablePython = true; };
````

Any idea how to fix this?
