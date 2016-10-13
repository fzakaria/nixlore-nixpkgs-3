From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slic3r gui fails
Date: Thu, 13 Oct 2016 17:56:30 +0000
Message-ID: <19271.c253588851@nixpkgs.nixlore.dev>
In-Reply-To: <19271@nixpkgs.nixlore.dev>
References: <19271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19271#issuecomment-253588851
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I get segfault (after upgrading OpenGL to 0.70):

```
$ ./result/bin/slic3r --gui
Segmentation fault
```
