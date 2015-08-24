From: "gavinrogers" <gavinrogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: money-manager-ex doesn't install
Date: Mon, 24 Aug 2015 13:49:53 +0000
Message-ID: <9424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9424
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
test]$ nix-env -i money-manager-ex
installing ‘money-manager-ex-0.9.5.1’
these derivations will be built:
  /nix/store/73bljfl46r8gksr634564hzlvsrxaam3-0.9.5.1-rHEAD.drv
  /nix/store/ijglzcd2lycpr42gr078rx23z4snrk6g-money-manager-ex-0.9.5.1.drv
building path(s) ‘/nix/store/lbazy20rzhh2cvpr66mlka7jz744k9qq-0.9.5.1-rHEAD’
exporting https://moneymanagerex.svn.sourceforge.net/svnroot/moneymanagerex/tags/releases/0.9.5.1 (rHEAD) into /nix/store/lbazy20rzhh2cvpr66mlka7jz744k9qq-0.9.5.1-rHEAD
Redirecting to URL 'https://svn.code.sf.net/p/moneymanagerex/code/tags/releases/0.9.5.1':
svn: E175013: Unable to connect to a repository at URL 'https://svn.code.sf.net/p/moneymanagerex/code/tags/releases/0.9.5.1'
svn: E175013: Access to '/p/moneymanagerex/code/tags/releases/0.9.5.1' forbidden
builder for ‘/nix/store/73bljfl46r8gksr634564hzlvsrxaam3-0.9.5.1-rHEAD.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/ijglzcd2lycpr42gr078rx23z4snrk6g-money-manager-ex-0.9.5.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ijglzcd2lycpr42gr078rx23z4snrk6g-money-manager-ex-0.9.5.1.drv’ failed
```

@viric there are very recent release for this on the website: http://www.moneymanagerex.org/features/overview

It looks like a good piece of software as well, I'll have a look into updating but I don't have time right now.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9424
