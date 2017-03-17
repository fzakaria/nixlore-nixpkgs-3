From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current NetworkManager in `master` causes a build failure by creating/accessing /homeless-shelter
Date: Fri, 17 Mar 2017 22:33:12 +0000
Message-ID: <23928.c287487682@nixpkgs.nixlore.dev>
In-Reply-To: <23928@nixpkgs.nixlore.dev>
References: <23928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23928#issuecomment-287487682
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well...

```
$ ls -al /
total 112
drwxr-xrwx  17 root root  4096 Mar 15 16:48 .
[...]
```

Not sure why that's world-writable.
