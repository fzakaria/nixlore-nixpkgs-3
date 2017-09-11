From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] petsc: init at 3.7.6
Date: Mon, 11 Sep 2017 07:38:04 +0000
Message-ID: <28368.c328444209@nixpkgs.nixlore.dev>
In-Reply-To: <28368@nixpkgs.nixlore.dev>
References: <28368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28368#issuecomment-328444209
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, yes. Do you want to make this PR? My WIP is now very similar to your's and my time is over for this two days on this topic.
Here's what I currently have working: https://github.com/Gricad/nixpkgs/commit/ee78e6d3f5c16b027d99cb8d8953b823a6c0df4a

I think that you can simply add the `fftw` stuff and add my `petscmpiexec` patch (and no more remove it in postinstall)
