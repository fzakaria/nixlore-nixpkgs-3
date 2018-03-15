From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkitgtk: 2.18 -> 2.20
Date: Thu, 15 Mar 2018 02:00:53 +0000
Message-ID: <37050.c373235242@nixpkgs.nixlore.dev>
In-Reply-To: <37050@nixpkgs.nixlore.dev>
References: <37050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37050#issuecomment-373235242
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome find. It seems that patch has already landed, however, when sneaking a `patchShebangs .` into `postPatch`, it found two more cases of `/bin/bash`, in something called `generate-parser.sh`. Running the build now ...
