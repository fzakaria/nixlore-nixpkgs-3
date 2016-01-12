From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgitLocal uses an incorrect way to get the git directory
Date: Tue, 12 Jan 2016 22:44:39 +0000
Message-ID: <10873.c171085700@nixpkgs.nixlore.dev>
In-Reply-To: <10873@nixpkgs.nixlore.dev>
References: <10873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10873#issuecomment-171085700
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hit on current master

```
building path(s) ‘/nix/store/s6ygcb7h9qbl43ak5sqfv4rkqrg204n4-put-in-git’
cp: cannot create regular file '.git/index-user': Permission denied
```
