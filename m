From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build poppler
Date: Fri, 12 Sep 2014 11:29:08 +0000
Message-ID: <4029.c55390748@nixpkgs.nixlore.dev>
In-Reply-To: <4029@nixpkgs.nixlore.dev>
References: <4029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4029#issuecomment-55390748
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see the following output line from the configure step:

```
-- Found Qt-Version 4.8.6 (using /bin/qmake-qt4)
```

The configure step did detect a `qt` installed on my system because it looked at the traditional absolute path `/bin`; I now understand the need for a chroot. Still, I'll try and see if I can make it work in a non-chrooted environment.
