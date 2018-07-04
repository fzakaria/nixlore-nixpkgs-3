From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: allow for binary caches that are not guaranteed to be available
Date: Wed, 04 Jul 2018 04:29:18 +0000
Message-ID: <42964.c402359753@nixpkgs.nixlore.dev>
In-Reply-To: <42964@nixpkgs.nixlore.dev>
References: <42964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42964#issuecomment-402359753
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At some point I used a following trick (which is also annoying to manage but oh well): I did SSH with port forwarding between the machines and listed the forwarded port on localhost as the binary cache; this way if there is no SSH it is at least a clear «binary cache down» outcome which  turned out simpler to handle.
