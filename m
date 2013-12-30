From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager-applet: re-do schema generation
Date: Mon, 30 Dec 2013 08:35:43 +0000
Message-ID: <1391.c31337213@nixpkgs.nixlore.dev>
In-Reply-To: <1391@nixpkgs.nixlore.dev>
References: <1391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1391#issuecomment-31337213
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are more examples of cache-file paths that should not propagate into envs and should be re-generated instead (also gtk icon cache files, something in TeX, maybe more). Currently there's only an ad-hoc solution for some of these in system envs. Unifying env generators and handling such cases better is long on my ToDo list, but feel free to come with a solution.
