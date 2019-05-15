From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saleae-logic: 1.2.10 -> 1.2.28
Date: Wed, 15 May 2019 18:21:44 +0000
Message-ID: <53844.c492767503@nixpkgs.nixlore.dev>
In-Reply-To: <53844@nixpkgs.nixlore.dev>
References: <53844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53844#issuecomment-492767503
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RostakaGmfun: I also have ```/run/opengl-driver/lib:/run/opengl-driver-32/lib``` in $LD_LIBRARY_PATH on my NixOS, but neither directory has the missing ```libGL.so.1``` file in it. (There are other libGL* files there though.) Anyway, your updated PR works. Thanks!
