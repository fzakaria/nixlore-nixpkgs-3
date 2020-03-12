From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/graphite: delete.
Date: Thu, 12 Mar 2020 08:43:05 +0000
Message-ID: <82371.c598070147@nixpkgs.nixlore.dev>
In-Reply-To: <82371@nixpkgs.nixlore.dev>
References: <82371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82371#issuecomment-598070147
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Apparently graphite-web-1.1.6 now supports django 2.x (released last October). The upstream project was dependent on unsupported django version for quite a long time.

I should probably try bring everything up to date. If I do not succeed shortly, then removal is the way to go. I’ll try to give it some time later today.

Anyway, it cannot stay as it is, so unless it is successfully updated, it should be removed.
