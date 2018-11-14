From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exhibitor: fix paths for zookeeper shell scripts
Date: Wed, 14 Nov 2018 14:32:09 +0000
Message-ID: <50348.c438681653@nixpkgs.nixlore.dev>
In-Reply-To: <50348@nixpkgs.nixlore.dev>
References: <50348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50348#issuecomment-438681653
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a huge fan of the hackery in the prestart script but it'll do for now, I guess, until someone decides to revamp it. Mind submitting a PR against 18.09 too for this? The service module is just broken, right?
