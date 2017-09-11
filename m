From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.gitolite may fail to initialize if dataDir is on non-root filesystem
Date: Mon, 11 Sep 2017 14:01:10 +0000
Message-ID: <29195.c328538307@nixpkgs.nixlore.dev>
In-Reply-To: <29195@nixpkgs.nixlore.dev>
References: <29195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29195#issuecomment-328538307
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I suppose. (Provided that we can't or don't want to delay `basic.target` until all filesystems are ready - this would be a generic, and thus preferred, solution.)

I'm going to prepare a PR to address this issue for gitolite.
