From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 6.9p1 -> 7.1p2
Date: Mon, 18 Jan 2016 10:59:31 +0000
Message-ID: <12411.c172497594@nixpkgs.nixlore.dev>
In-Reply-To: <12411@nixpkgs.nixlore.dev>
References: <12411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12411#issuecomment-172497594
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand it correctly, by default we've been using DSA keys (i.e. ssh-dss) but those recently started to be considered not secure enough. Therefore it seems to me we _do_ want to force host key regeneration to improve security.
