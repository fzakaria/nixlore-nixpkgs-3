From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing pip in virtual env when using venv module from python3.withPackages
Date: Thu, 12 Mar 2020 08:47:16 +0000
Message-ID: <79702.c598071783@nixpkgs.nixlore.dev>
In-Reply-To: <79702@nixpkgs.nixlore.dev>
References: <79702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79702#issuecomment-598071783
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But indeed, `venv` does function with normal `python` but not with `python.withPackages`.

```
$ python3 -m venv /tmp/venv2
Error: Command '['/tmp/venv2/bin/python3.7', '-Im', 'ensurepip', '--upgrade', '--default-pip']' returned non-zero exit status 1.
```
Also shown in https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-575018090.
