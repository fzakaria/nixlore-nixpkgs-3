From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.pullImage` fails to pull image when behind corporate proxy
Date: Tue, 12 Sep 2017 14:46:59 +0000
Message-ID: <29271.c328875959@nixpkgs.nixlore.dev>
In-Reply-To: <29271@nixpkgs.nixlore.dev>
References: <29271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29271#issuecomment-328875959
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I am not fond of my qemu solution either and skopeo looks nice. If I knew about it back then, I would probably used it. Project is maintained and works (just tried loading image into docker downloaded from docker registry with skopeo).
