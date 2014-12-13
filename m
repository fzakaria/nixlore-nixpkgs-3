From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add gitlab and gitlab-shell.
Date: Sat, 13 Dec 2014 15:07:18 +0000
Message-ID: <4796.c66879168@nixpkgs.nixlore.dev>
In-Reply-To: <4796@nixpkgs.nixlore.dev>
References: <4796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4796#issuecomment-66879168
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could use the version we have packaged ourselves?

On Sat, Dec 13, 2014 at 3:59 PM, teh notifications@github.com wrote:

> Hm that's annoying. First I hadn't noticed that we pulled in a binary
> dependency specific to linux, but there also isn't a 32bit build:
> https://rubygems.org/gems/libv8/versions
> 
> Maybe we can disable gitlab if system is i686?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4796#issuecomment-66878895.
