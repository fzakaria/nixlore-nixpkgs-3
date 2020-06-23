From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirage: init at 0.5.1
Date: Tue, 23 Jun 2020 20:20:38 +0000
Message-ID: <84150.c648396364@nixpkgs.nixlore.dev>
In-Reply-To: <84150@nixpkgs.nixlore.dev>
References: <84150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84150#issuecomment-648396364
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried mirage and it works, except that I cannot decrypt messages sent or received in mirage. I wonder if there is an optional dependency to enable it, or something like that, as it is advertised that it should work.

For some reason, the update of matrix-nio makes pantalaimon tests hang. (the update of pantalaimon without the upgrade of matrix-nio works fine) Can you reproduce? Unfortunately I'm a bit short on time to investigate.
