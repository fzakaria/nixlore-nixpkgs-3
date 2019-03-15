From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT version mismatch error
Date: Fri, 15 Mar 2019 02:17:22 +0000
Message-ID: <37864.c473133799@nixpkgs.nixlore.dev>
In-Reply-To: <37864@nixpkgs.nixlore.dev>
References: <37864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37864#issuecomment-473133799
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I've found that qt is both in the system- and user-environment:

```
/home/user/.nix-profile/bin/../lib/qt-5.10
/home/user/.nix-profile/bin/../lib/qt-5.11
/run/current-system/sw/bin/../lib/qt-5.11
```

Now, what? How can I find out, which programs cause this?
