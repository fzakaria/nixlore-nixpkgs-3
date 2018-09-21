From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: disable synctexSupport by default
Date: Fri, 21 Sep 2018 07:11:56 +0000
Message-ID: <47033.c423437038@nixpkgs.nixlore.dev>
In-Reply-To: <47033@nixpkgs.nixlore.dev>
References: <47033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47033#issuecomment-423437038
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think Zathura builds fine on master

Correct, but that's because 18.09 is already on texlive 2018 (which causes Zathura to fail) while master is still on texlive 2017. The 2018 update is in staging-next which has been delayed for weeks (#45941). As soon as staging-next is merged, master will have the same issue.

So no, I think this PR should go to master.
