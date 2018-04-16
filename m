From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Mon, 16 Apr 2018 10:05:40 +0000
Message-ID: <38991.c381548172@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-381548172
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting the following warning when I run any GTK application from master.

```
(process:9154): Gtk-WARNING **: 12:00:47.472: Locale not supported by C library.
	Using the fallback 'C' locale.
```

Possibly something to do with recent [glibc bump](https://github.com/NixOS/nixpkgs/commit/273e58ebd9f8ef04948a89d496c7cb23dab8cbe8)?
