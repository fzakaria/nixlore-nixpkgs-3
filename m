From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan setup instructions
Date: Sat, 12 Jan 2019 14:21:40 +0000
Message-ID: <52639.c453751356@nixpkgs.nixlore.dev>
In-Reply-To: <52639@nixpkgs.nixlore.dev>
References: <52639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52639#issuecomment-453751356
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry. I figured out I was removing that value by mkForcing the variable XDG_DATA_DIRS to configure a theme. I didn't know it was possibile to use a list to let nix merge the paths.
