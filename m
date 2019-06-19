From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cum: init at 0.9.1
Date: Wed, 19 Jun 2019 04:51:29 +0000
Message-ID: <63498.c503405157@nixpkgs.nixlore.dev>
In-Reply-To: <63498@nixpkgs.nixlore.dev>
References: <63498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63498#issuecomment-503405157
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] phases are respected
- [x] patches that are remotely available are fetched with `fetchpatch`

##### Possible improvements

- Is there a reason you're fetching from GitHub and not from [PyPi](https://pypi.org/project/cum/)? I think when possible its preferred to use PyPi, but I could be wrong.
- Why do you remove the license and tests? Are the tests broken? If so you might want to document the reason in a comment, so that they can be enabled if they're fixed.

##### Comments
