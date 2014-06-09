From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker support
Date: Mon, 09 Jun 2014 18:42:54 +0000
Message-ID: <1088.c45527745@nixpkgs.nixlore.dev>
In-Reply-To: <1088@nixpkgs.nixlore.dev>
References: <1088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1088#issuecomment-45527745
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric by my observations docker was never ment for running whole os.
It's security configuration drops a lot, forget even starting something
like upstart, and forget about systemd. Docker's proposed solution is
starting speciffic init scripts or processes with supervisord. It was made
for containerization of processes and not systems. Yes it has privileged
mode, but forget deploying in privileged mode.
On Jun 9, 2014 6:58 PM, "Domen Kožar" notifications@github.com wrote:

> I guess we need another issue "NixOS running on Docker"?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/1088#issuecomment-45514969.
