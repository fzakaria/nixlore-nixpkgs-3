From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] matrix-appservice-irc: init at 0.12.0
Date: Mon, 10 Jun 2019 16:01:55 +0000
Message-ID: <62864.c500473552@nixpkgs.nixlore.dev>
In-Reply-To: <62864@nixpkgs.nixlore.dev>
References: <62864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62864#issuecomment-500473552
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 wrote:
> @pacien before I start the testing - can you please move the package into its own directory as done for the discord bridge? It's IMHO better to move such big packages into their own directory as they tend to make the maintenance of such a big package set even harder and it's easier for me to cherry-pick this onto my nixpkgs tracking branch I use to deploy my stuff :)

Even though I agree that it's simpler to isolate and cherry-pick, I remember having been told to do the exact opposite for another PR: https://github.com/NixOS/nixpkgs/pull/58096#issuecomment-483024600
