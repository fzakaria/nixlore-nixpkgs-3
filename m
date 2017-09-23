From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix the automatic override for networking.nameservers when services.bind is enabled.
Date: Sat, 23 Sep 2017 14:26:33 +0000
Message-ID: <29503.c331639133@nixpkgs.nixlore.dev>
In-Reply-To: <29503@nixpkgs.nixlore.dev>
References: <29503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29503#issuecomment-331639133
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change breaks my name server: https://github.com/NixOS/nixpkgs/pull/29205#pullrequestreview-63014190. @fpletz, can you please revert this merge? I don't think we should add this PR as-is.
