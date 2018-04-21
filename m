From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy for outdated packages
Date: Sat, 21 Apr 2018 06:54:35 +0000
Message-ID: <39282.c383272918@nixpkgs.nixlore.dev>
In-Reply-To: <39282@nixpkgs.nixlore.dev>
References: <39282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39282#issuecomment-383272918
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, when a software is unmaintained since years, it is very likely that there are security issues with it.

One guy in the IRC said Hydra broke on Mono one month ago, this is what I was referring to.

I suggest an `outdated` repo, where those packages get transferred automatically once broken on Hydra and untouched afterwards for a specific period of time.

I suggest one up to two months 

Then one mail again to the maintainer and one notification into the IRC, that the package is moved now.

What is your opinion?
