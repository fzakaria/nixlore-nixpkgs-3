From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] agate: 1.2.2 -> 1.5.5
Date: Sun, 12 Feb 2017 02:44:35 +0000
Message-ID: <22689.c279192501@nixpkgs.nixlore.dev>
In-Reply-To: <22689@nixpkgs.nixlore.dev>
References: <22689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22689#issuecomment-279192501
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error seems to be `no space left on the device`, and an unrelated error on `python cairocffi`. They don't seem related to my commits, and the package that errs out `pythonPackages.cairocffi` also errors out without my commits on OSX.
