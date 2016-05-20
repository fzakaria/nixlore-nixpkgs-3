From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup broken under python35
Date: Fri, 20 May 2016 14:27:02 +0000
Message-ID: <15576.c220620601@nixpkgs.nixlore.dev>
In-Reply-To: <15576@nixpkgs.nixlore.dev>
References: <15576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15576#issuecomment-220620601
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed 06fc3790bcbe462d4ef2c555cd67d65e18c7a562 for attic and b12c9b83b560c52930e1fc01772d5b55ea18e99a for borgbackup, fixing the build by using with python 3.4 instead of 3.5.
