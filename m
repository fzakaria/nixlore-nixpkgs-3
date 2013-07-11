From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Slic3r, a 3D printer tool
Date: Thu, 11 Jul 2013 00:11:47 +0000
Message-ID: <737.c20782481@nixpkgs.nixlore.dev>
In-Reply-To: <737@nixpkgs.nixlore.dev>
References: <737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/737#issuecomment-20782481
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will test this with my printer tomorrow. Thanks!
On Jul 11, 2013 1:54 AM, "Bjørn Forsman" notifications@github.com wrote:

> @the-kenny https://github.com/the-kenny: I hope you don't mind that I
> post this pull request now that you have posted yours :-) I am just eager
> to get the slic3r branch merged. It feels like I've had it in my tree
> forever... well, according to git, since 28th of april.
>
> I have
> - bumped Slic3r to the latest 0.9.10b release (which according to the
>   author works fine, even if the tests don't work[1])
> - added desktop item
> - cleaned up my branch so it's easy to review
>
> Slic3r has issues with perl 5.16 (nixpkgs default), so I use perl 5.14. I
> have also made a commit that enables building of some modules against perl
> 5.10 (I tried to use perl 5.10 with slic3r for a while).
>
> ## [1] alexrj/Slic3r#1303 https://github.com/alexrj/Slic3r/issues/1303
>
> You can merge this Pull Request by running
>
>   git pull https://github.com/bjornfor/nixpkgs slic3r
>
> Or view, comment on, or merge it at:
>
>   https://github.com/NixOS/nixpkgs/pull/737
> Commit Summary
> - ExtUtilsTypemapsDefault: fix for perl < 5.16
> - perlPackages: compatibility with perl <= 5.10
> - slic3r: new package
>
> File Changes
> - _A_ pkgs/applications/misc/slic3r/default.nixhttps://github.com/NixOS/nixpkgs/pull/737/files#diff-0(61)
> - _M_ pkgs/top-level/all-packages.nixhttps://github.com/NixOS/nixpkgs/pull/737/files#diff-1(16)
> - _M_ pkgs/top-level/perl-packages.nixhttps://github.com/NixOS/nixpkgs/pull/737/files#diff-2(39)
>
> Patch Links:
> - https://github.com/NixOS/nixpkgs/pull/737.patch
> - https://github.com/NixOS/nixpkgs/pull/737.diff
