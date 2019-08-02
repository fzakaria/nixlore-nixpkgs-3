From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox tries to set itself as a default browser on every run
Date: Fri, 02 Aug 2019 20:43:39 +0000
Message-ID: <65679.c517838575@nixpkgs.nixlore.dev>
In-Reply-To: <65679@nixpkgs.nixlore.dev>
References: <65679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65679#issuecomment-517838575
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think that's quite it.

That doesn't fix the issue in firefox, in the report this behavior was triggered even if the variable was set in the environment. And in general that probably shouldn't be happening so I fixed that.
