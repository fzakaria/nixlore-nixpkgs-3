From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish shell segfaults trying to run script in a NixOS docker
Date: Fri, 12 Apr 2019 17:56:36 +0000
Message-ID: <59357.c482666393@nixpkgs.nixlore.dev>
In-Reply-To: <59357@nixpkgs.nixlore.dev>
References: <59357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59357#issuecomment-482666393
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that it segfaults sounds liker a fish bug to me. With bash, I get this:

```
# test.sh file
source ./test.sh
```

```
$ source ./test.sh
./test.sh:1: job table full or recursion limit exceeded
```
