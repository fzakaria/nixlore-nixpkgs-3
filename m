From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polkit: propagate glib, other cleanups
Date: Wed, 09 Oct 2019 21:34:58 +0000
Message-ID: <70453.r299712022@nixpkgs.nixlore.dev>
In-Reply-To: <70453@nixpkgs.nixlore.dev>
References: <70453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70453#pullrequestreview-299712022
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah, it appears that polkit-agent headers include gobject headers too, even though they are not mentioned in its `Requires`.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
