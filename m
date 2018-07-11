From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom GUI is not shown
Date: Wed, 11 Jul 2018 18:19:03 +0000
Message-ID: <43350.c404264092@nixpkgs.nixlore.dev>
In-Reply-To: <43350@nixpkgs.nixlore.dev>
References: <43350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43350#issuecomment-404264092
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst I installed to a profile using your reproduction steps, and it works fine here.

What is in your `LD_LIBRARY_PATH` in your shell? At least here it's:

```
$ echo $LD_LIBRARY_PATH 
/run/opengl-driver/lib:/run/opengl-driver-32/lib
```
