From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build broken on master and 18.03
Date: Tue, 17 Apr 2018 08:45:53 +0000
Message-ID: <39001.c381903964@nixpkgs.nixlore.dev>
In-Reply-To: <39001@nixpkgs.nixlore.dev>
References: <39001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39001#issuecomment-381903964
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen A cleaner workaround (and possibly the real fix) is to add boost to the propagatedBuildInputs of Nix itself.

Not sure which direction to take with this, though.
