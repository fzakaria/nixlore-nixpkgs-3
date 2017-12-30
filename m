From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: Avoid patchShebangs in the darwin build
Date: Sat, 30 Dec 2017 02:19:53 +0000
Message-ID: <33084.c354522284@nixpkgs.nixlore.dev>
In-Reply-To: <33084@nixpkgs.nixlore.dev>
References: <33084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33084#issuecomment-354522284
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should fix `patchShebangs` proper, given that we maintain it, instead of working around it.
