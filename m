From: "shunxing" <shunxing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing libtiff : Network is unreachable
Date: Fri, 26 Jun 2015 08:04:52 +0000
Message-ID: <8516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8516
X-GitHub-Login: shunxing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi everyone,

I wanted to install libtiff-4.0.3 but it uses svn to download the package. However, I got this error when I try to install it:

svn: E000101: Unable to connect to a repository at URL 'svn://svn.archlinux.org/packages/libtiff/trunk'
svn: E000101: Can't connect to host 'svn.archlinux.org': Network is unreachable

I'm wondering if the source is out of date. Indeed, there is no package called trunk in http://archlinux.org.

Could someone try to fix this issue with me ? Is there something wrong with fetchsvn?

Moreover, I configured ~/.subversion/servers to add a proxy for svn.

Thanks in advance :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8516
