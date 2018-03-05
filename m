From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] default to including "man" in outputsToInstall
Date: Mon, 05 Mar 2018 22:59:46 +0000
Message-ID: <35884.c370598513@nixpkgs.nixlore.dev>
In-Reply-To: <35884@nixpkgs.nixlore.dev>
References: <35884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35884#issuecomment-370598513
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that it's use-case dependant of whether the `man` output needs to be installed in a particular `buildEnv` or not, that would be a global solution to a local problem.
