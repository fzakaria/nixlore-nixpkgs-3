From: "x42" <x42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: x42-plugins: do not know how to unpack source archive
Date: Wed, 19 Jul 2017 18:24:45 +0000
Message-ID: <20950.c316474603@nixpkgs.nixlore.dev>
In-Reply-To: <20950@nixpkgs.nixlore.dev>
References: <20950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20950#issuecomment-316474603
X-GitHub-Login: x42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does `file x42-plugins-20170428.tar.xz` say?  Do you have `xz` installed on the build-machine or a `tar` built with lzma support?

Does the file's sha1sum match the upstream release?
```
fd96c827aac170e22deb038966f3d2e55b5740c7 x42-plugins-20170428.tar.xz
```
