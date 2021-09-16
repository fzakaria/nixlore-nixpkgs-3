From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: changing part of a declarative container restarts the whole container
Date: Thu, 16 Sep 2021 17:51:19 +0000
Message-ID: <82217.c921108630@nixpkgs.nixlore.dev>
In-Reply-To: <82217@nixpkgs.nixlore.dev>
References: <82217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82217#issuecomment-921108630
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, this was mostly because of the networking bits, which are right now part of the start script.

https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-909159831 from @Ma27 should actually fix this, too.
