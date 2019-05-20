From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.jupyterlab: 0.35.4 -> 0.35.5
Date: Mon, 20 May 2019 03:03:19 +0000
Message-ID: <60721.c493823963@nixpkgs.nixlore.dev>
In-Reply-To: <60721@nixpkgs.nixlore.dev>
References: <60721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60721#issuecomment-493823963
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe that this release allows us to use the latest jupyterlab_server. See this issue #60159. So jupyterlab_server needs to be bumped as well.

the patch applied in #60159 relaxed the dependency on jupyterlab_server, it has hit upstream, but looks like is going to be included in, soon to be released, v1.0.0; and was not backported to stable.
There are no new releases of jupyterlab_server.
