From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meld-3.16.4 from unstable channel crashes
Date: Wed, 11 Jan 2017 16:14:13 +0000
Message-ID: <21669.c271912253@nixpkgs.nixlore.dev>
In-Reply-To: <21669@nixpkgs.nixlore.dev>
References: <21669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21669#issuecomment-271912253
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could avoid the crash after uninstalling unused python packages in my profile.

**pygobject-3.20.0**
python-curses-2.7.13
python2.7-pyserial-2.7
python2.7-pysqlite-2.8.3

I am assuming removing pygobject fixed the problem.
