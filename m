From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT version mismatch error
Date: Tue, 12 Mar 2019 21:39:17 +0000
Message-ID: <37864.c472191844@nixpkgs.nixlore.dev>
In-Reply-To: <37864@nixpkgs.nixlore.dev>
References: <37864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37864#issuecomment-472191844
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please re-open the issue?
I have the same "Cannot mix incompatible Qt library" problem with *several* programs, e.g.:

```
$ openscad
...
Cannot mix incompatible Qt library (version 0x50b01) with this library (version 0x50b03)

$ mubmle
...
Cannot mix incompatible Qt library (version 0x50b01) with this library (version 0x50b03)

$ nethack-qt
...
Cannot mix incompatible Qt library (version 0x50b01) with this library (version 0x50b03)

$ phototonic
...
Cannot mix incompatible Qt library (version 0x50b03) with this library (version 0x50b01)
```
Is there *any* way to make these programs work again?
