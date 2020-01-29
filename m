From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upgrade QGIS to 3.10.2
Date: Wed, 29 Jan 2020 13:10:57 +0000
Message-ID: <78755.c579748325@nixpkgs.nixlore.dev>
In-Reply-To: <78755@nixpkgs.nixlore.dev>
References: <78755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78755#issuecomment-579748325
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, I am facing the same `pyproj` issue for the moment…

pyproj seems to have proj-6.3.0 support as a work in progress (https://github.com/pyproj4/pyproj/issues/487) planned for release 2.5.0.

We might have to wait for it before all this can be finalized.
