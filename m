From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.0.20 -> 5.1.2 (and guest additions)
Date: Fri, 05 Aug 2016 15:26:50 +0000
Message-ID: <17502.c237881045@nixpkgs.nixlore.dev>
In-Reply-To: <17502@nixpkgs.nixlore.dev>
References: <17502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17502#issuecomment-237881045
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to hold off on this for a bit because our current Vagrant version (1.8.4) doesn't support Virtualbox 5.1.x. Vagrant 1.8.5 is out, but has [a serious bug](https://github.com/mitchellh/vagrant/issues/7610) that has been fixed in master and is slated for the next release (1.8.6), which I'd like to wait for.
