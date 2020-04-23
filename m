From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libva: iris_drv_video.so not found
Date: Thu, 23 Apr 2020 19:34:24 +0000
Message-ID: <85850.c618616960@nixpkgs.nixlore.dev>
In-Reply-To: <85850@nixpkgs.nixlore.dev>
References: <85850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85850#issuecomment-618616960
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR for the update: #85886

Note: I added the regression label as `iris` is the new default since Mesa 20 (the previous default driver was `i965`). As a result NixOS `20.03` shouldn't be affected by this as we stayed on Mesa 19.
