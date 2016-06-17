From: "anders-memsql" <anders-memsql@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Set KillUserProcesses=no in logind.conf
Date: Fri, 17 Jun 2016 20:37:39 +0000
Message-ID: <16021.c226875471@nixpkgs.nixlore.dev>
In-Reply-To: <16021@nixpkgs.nixlore.dev>
References: <16021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16021#issuecomment-226875471
X-GitHub-Login: anders-memsql
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in support of this diff. Regardless of how well it turns out in the future, I think it makes sense to wait for a bigger distro to do the bulk of the work of patching upstream software (e.g. tmux) to work well with this feature. Being among the first distros to kill user processes isn't a big part of NixOS's value proposition
