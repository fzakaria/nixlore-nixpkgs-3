From: "drozv" <drozv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix x11 include and lib parameters for configure script.
Date: Fri, 13 Jun 2014 15:33:07 +0000
Message-ID: <2923.c46025497@nixpkgs.nixlore.dev>
In-Reply-To: <2923@nixpkgs.nixlore.dev>
References: <2923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2923#issuecomment-46025497
X-GitHub-Login: drozv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense to me, maybe x11 support should be enabled based on services.xserver.enable ?
