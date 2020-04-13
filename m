From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The hyperswarm js library cannot find the other nodes in a nixos test.
Date: Mon, 13 Apr 2020 05:32:26 +0000
Message-ID: <84740.c612758026@nixpkgs.nixlore.dev>
In-Reply-To: <84740@nixpkgs.nixlore.dev>
References: <84740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84740#issuecomment-612758026
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you open up the firewall on your nodes? Looking at the source code hackerchat requires port 31337 to be open.
