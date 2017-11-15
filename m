From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hwinfo: 21.38 -> 21.50
Date: Wed, 15 Nov 2017 21:53:50 +0000
Message-ID: <31716.r76943410@nixpkgs.nixlore.dev>
In-Reply-To: <31716@nixpkgs.nixlore.dev>
References: <31716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31716#pullrequestreview-76943410
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Re. `DESTDIR=$(out)" "LIBDIR=/lib`: technically this is a lie — our DESTDIR is empty and LIBDIR is `${out}/lib` (this is usually achieved by setting `PREFIX=$(out)`) — but if the application works anyway, and since you did not write this, this is good to go.

Reviewed-by: orivej <orivej@users.noreply.github.com>
