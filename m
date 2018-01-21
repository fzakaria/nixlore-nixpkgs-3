From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Sun, 21 Jan 2018 13:35:39 +0000
Message-ID: <34084.c359248927@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-359248927
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for helping. 
1) I believe that would actually require fetching all of chromium sources (around 2.1 GB)
2) Ok, will fix
3)
4) How exactly do I edit my nixos modules? Is it safe? Can I roll back if something goes wrong?
5) There's only docs in `$out/usr`, should I just move the `share` folder to the `$out`?
6) Ok, I was just messing around with it, will fix
7) Thanks, will do

- [ ] Fix src url issue
- [x] Fix fetchgit
- [x] Create a module
- [x] Move docs somewhere
- [x] Fix patchelf

I updated the [gist](https://gist.github.com/balsoft/997fae0c1b454353ca46d4a16a68ef41)
