From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 6.9p1 -> 7.1p2
Date: Wed, 17 Feb 2016 18:46:13 +0000
Message-ID: <12411.c185344468@nixpkgs.nixlore.dev>
In-Reply-To: <12411@nixpkgs.nixlore.dev>
References: <12411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12411#issuecomment-185344468
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting host mismatch errors:

```
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@    WARNING: REMOTE HOST IDENTIFICATION HAS CHANGED!     @
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
IT IS POSSIBLE THAT SOMEONE IS DOING SOMETHING NASTY!
Someone could be eavesdropping on you right now (man-in-the-middle attack)!
It is also possible that a host key has just been changed.
The fingerprint for the ED25519 key sent by the remote host is
SHA256:BmzQVOOWu1Ppfsg6J//75Yq8E7fMk1JNjSWIDN8z0Ys.
Please contact your system administrator.
Add correct host key in /home/ielectric/.ssh/known_hosts to get rid of this message.
Offending ECDSA key in /home/ielectric/.ssh/known_hosts:116
ED25519 host key for eiger.snabb.co has changed and you have requested strict checking.
Host key verification failed.
```
