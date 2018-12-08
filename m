From: "carlosdagos" <carlosdagos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document locale issues
Date: Sat, 08 Dec 2018 09:14:03 +0000
Message-ID: <6878.c445444802@nixpkgs.nixlore.dev>
In-Reply-To: <6878@nixpkgs.nixlore.dev>
References: <6878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6878#issuecomment-445444802
X-GitHub-Login: carlosdagos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hints. In my case I had installed rofi via `nix-env -iA nixos.rofi` and when I upgraded to 18.09 it started to spit out the `Failed to set locale.` error.

I just did `nix-env -e nixos.rofi` and added it to `configuration.nix` to fix (though I guess doing `nix-env -iA nixos.rofi` again would've fixed it as well) :+1:
