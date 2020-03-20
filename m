From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Fri, 20 Mar 2020 14:31:07 +0000
Message-ID: <77383.c601730581@nixpkgs.nixlore.dev>
In-Reply-To: <77383@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383#issuecomment-601730581
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One question regarding `libreoffice-online` and `collabora-office`: Which one do we need for nextcloud and what is the functional difference.
> 
> For nextcloud you can choose between `libreoffice-online` (which has `libreoffice-fresh` as a dependency) or `collabora-online` (which has `collabora-office`) as a dependency. The `collabora-*` packages are based on older version of LibreOffice and are supposed to be more stable/polished. I think most nextcloud users use `collabora-online` because they have docker image available that is easy to use.

Ok. Does `libreoffice-online` has any other use cases that might be relevant for nixpkgs? Otherwise I would go with `collobora-online`.
