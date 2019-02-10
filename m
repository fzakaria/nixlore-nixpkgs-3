From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failed to run matrix-synapse tests
Date: Sun, 10 Feb 2019 21:26:43 +0000
Message-ID: <41038.c462175455@nixpkgs.nixlore.dev>
In-Reply-To: <41038@nixpkgs.nixlore.dev>
References: <41038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41038#issuecomment-462175455
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce with current master. I guess matrix-synapse 0.99 / the switch to python3 made synapse fast enough so that even on my old machines, the race condition doesn't show up anymore.
