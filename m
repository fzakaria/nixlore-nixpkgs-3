From: "juselius" <juselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk_3: init at 3.0.100
Date: Sun, 20 Oct 2019 08:03:47 +0000
Message-ID: <69392.c544230229@nixpkgs.nixlore.dev>
In-Reply-To: <69392@nixpkgs.nixlore.dev>
References: <69392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69392#issuecomment-544230229
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building a more substantial project using my homedir hack, and again it failed with permission denied trying to create AppHost. When I copy the _whole_ sdk directory to $HOME/.dotnet/sdk, and run ``chmod -R u+w`` on the whole thing it works. Not very nice.
