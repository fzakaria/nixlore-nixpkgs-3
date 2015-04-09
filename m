From: "OOPMan" <OOPMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live USB/DVD fails in UEFI mode
Date: Thu, 09 Apr 2015 10:10:51 +0000
Message-ID: <7132.c91182113@nixpkgs.nixlore.dev>
In-Reply-To: <7132@nixpkgs.nixlore.dev>
References: <7132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7132#issuecomment-91182113
X-GitHub-Login: OOPMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried loglevel=7 debug systemd.unit=rescue.target

Once again, the lock-up occurred. Here's snapshot of the freeze.

![](https://lh5.googleusercontent.com/-J28B8cygPXw/VSZPXQDYktI/AAAAAAAADrM/RTzEP-ajthY/w1145-h859-no/20150408_133338.jpg)
