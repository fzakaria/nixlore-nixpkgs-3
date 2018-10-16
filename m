From: "tuxinaut" <tuxinaut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Headphone audio doesn't work anymore
Date: Tue, 16 Oct 2018 20:50:11 +0000
Message-ID: <34460.c430395596@nixpkgs.nixlore.dev>
In-Reply-To: <34460@nixpkgs.nixlore.dev>
References: <34460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34460#issuecomment-430395596
X-GitHub-Login: tuxinaut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem yesterday.

This simple command helped in the end ...

```
$ alsactl restore
```
