From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brother MFC7860DW cups lpr wrapper drivers.
Date: Mon, 04 May 2015 15:27:58 +0000
Message-ID: <7596.c98753129@nixpkgs.nixlore.dev>
In-Reply-To: <7596@nixpkgs.nixlore.dev>
References: <7596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7596#issuecomment-98753129
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So do the generic drivers work just fine or are the model specific ones still needed, it sounds like from what your stating that the generics work.  It would be cleaner if we don't have to specify a specific driver and instead could enable brother printers as a whole.

For the config I'll have to look into what is going on, but typically it is best to avoid having to put anything in `/usr` if at all possible.  It defeats the purpose of the `/nix/store`.  I am trying to solve a similar problem with the nvidia drivers at the moment.
