From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ventoy: init at 1.0.07
Date: Thu, 30 Apr 2020 21:07:24 +0000
Message-ID: <86382.c622112606@nixpkgs.nixlore.dev>
In-Reply-To: <86382@nixpkgs.nixlore.dev>
References: <86382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86382#issuecomment-622112606
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some dependencies are not hardcoded:
- coreutils
- gnugrep
- util-linux
- probably others

So you actually need the wrapper :)


Try running it in an empty path: 
```
Some tools can not run in current system. Please check log.txt for detail.
```
