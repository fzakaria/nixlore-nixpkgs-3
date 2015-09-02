From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make polkit optional for a minimal gui system
Date: Wed, 02 Sep 2015 08:24:56 +0000
Message-ID: <8147.c136974651@nixpkgs.nixlore.dev>
In-Reply-To: <8147@nixpkgs.nixlore.dev>
References: <8147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8147#issuecomment-136974651
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fread2281 disabling polkit support in packages when disabling the polkit service is not a good idea. First of all, it will recompile those packages, and I'm sure it can be worse than just recompiling spidermonkey as you say. The choice must be up to the user to disable polkit support in packages.
