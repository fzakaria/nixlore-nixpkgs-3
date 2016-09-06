From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bump digikam to 5.1
Date: Tue, 06 Sep 2016 13:24:16 +0000
Message-ID: <17552.c244948512@nixpkgs.nixlore.dev>
In-Reply-To: <17552@nixpkgs.nixlore.dev>
References: <17552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17552#issuecomment-244948512
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-kenny I struggled for some time to have digikam delete pictures for me because the kio-slave for trash:/ wouldn't launch. "nix-env -i kderuntime" into my user's nix-env eventually solved that problem as apparently it had nothing to do with digikam's own dependencies. I expect KDE5 to be much more of a hassle free experience, so I am committed to my bounty :)
