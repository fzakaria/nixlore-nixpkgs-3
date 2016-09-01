From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: subdirs.el isn't being loaded properly from load-path
Date: Thu, 01 Sep 2016 01:42:40 +0000
Message-ID: <18146.c243952814@nixpkgs.nixlore.dev>
In-Reply-To: <18146@nixpkgs.nixlore.dev>
References: <18146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18146#issuecomment-243952814
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although what you suggest looks really neat and I'm definitely going to give that a go, I'm sure others will be confused (as I was) by the presence of `subdirs.el` and sub-directories not being loaded as this deviates from normal behavior.

My own workaround was just to add the sub-directory to the load path and everything is peachy.
