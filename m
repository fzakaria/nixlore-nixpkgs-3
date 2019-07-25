From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 100 nixos-containers
Date: Thu, 25 Jul 2019 20:23:18 +0000
Message-ID: <65001.c515200100@nixpkgs.nixlore.dev>
In-Reply-To: <65001@nixpkgs.nixlore.dev>
References: <65001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65001#issuecomment-515200100
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that this _should_ work. I also think however that it's probably not a problem at our side; given that nixos-container is a thin wrapper around nspawn. Can you reproduce this bug with plain nspawn containers?
