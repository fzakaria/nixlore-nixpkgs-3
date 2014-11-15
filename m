From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SLiMlock needs suid
Date: Sat, 15 Nov 2014 22:47:59 +0000
Message-ID: <2954.c63196202@nixpkgs.nixlore.dev>
In-Reply-To: <2954@nixpkgs.nixlore.dev>
References: <2954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2954#issuecomment-63196202
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a permissions denied issue with `slock` as well. Running `sudo slock` for me locks the screen as the root user, but running `slock` without root privileges just gives me:

```
$ slock
slock: cannot retrieve shadow entry (make sure to suid or sgid slock)
```
