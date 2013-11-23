From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Sat, 23 Nov 2013 07:52:10 +0000
Message-ID: <1248.c29128034@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-29128034
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs: b6a720141ed178e80056328f0315711c73ba5fe3

[root@wdl:~/nixpkgs]# hostname -va
gethostname()=`wdl.d.apt.wkennington.com'
Resolving`wdl.d.apt.wkennington.com' ...
hostname: Unknown host

From what I could determine it looks like something to do with nss-myhostname is broken.
