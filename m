From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roaming laptop: network proxy configuration
Date: Tue, 25 Jul 2017 04:23:41 +0000
Message-ID: <27535.c317625207@nixpkgs.nixlore.dev>
In-Reply-To: <27535@nixpkgs.nixlore.dev>
References: <27535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27535#issuecomment-317625207
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj  Exporting environment variables does not seem to work when trying to do 

`nix-env -i`

Does nix-env -i run in a different environment? If yes, how do I set the proxy variables for that environment?
