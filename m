From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X won't start with Nvidia or Nouveau drivers on GTX 860M
Date: Tue, 22 Oct 2024 09:40:11 +0000
Message-ID: <7696.c2428792733@nixpkgs.nixlore.dev>
In-Reply-To: <7696@nixpkgs.nixlore.dev>
References: <7696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7696#issuecomment-2428792733
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If any one comes across this, I was able to get mine working with `videoDrivers = [ "modesetting" "nvidia" ];` instead of `["intel" "nvidia"]`
