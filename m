From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] RFC: collectd: enable a bunch of plugins (by adding more deps)
Date: Mon, 07 Jul 2014 15:02:29 +0000
Message-ID: <2951.c48190281@nixpkgs.nixlore.dev>
In-Reply-To: <2951@nixpkgs.nixlore.dev>
References: <2951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2951#issuecomment-48190281
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, a reasonable approach is to enable everything by default, but to give users an opportunity to override certain features to `null` if they want a smaller build.
