From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail: cannot switch euid/egid to root
Date: Thu, 22 Dec 2016 13:42:09 +0000
Message-ID: <21356.c268801805@nixpkgs.nixlore.dev>
In-Reply-To: <21356@nixpkgs.nixlore.dev>
References: <21356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21356#issuecomment-268801805
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you add
```
security.setuidPrograms = [ "firejail" ];
```
