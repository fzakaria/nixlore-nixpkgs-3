From: "sushi-shi" <sushi-shi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: printing hplip: - hp-toolbox (HP Device Manager) broken, needs pkg depends
Date: Wed, 18 Mar 2020 13:49:24 +0000
Message-ID: <37857.c600634344@nixpkgs.nixlore.dev>
In-Reply-To: <37857@nixpkgs.nixlore.dev>
References: <37857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37857#issuecomment-600634344
X-GitHub-Login: sushi-shi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@christianharke try starting it in interactive mode (`hp-setup -i`). Tell it that you don't want to install another queue. And that should be enough for a printer to start working.
