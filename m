From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wire-desktop: refactor to add Darwin support
Date: Tue, 16 Jul 2019 19:06:10 +0000
Message-ID: <64931.c511945688@nixpkgs.nixlore.dev>
In-Reply-To: <64931@nixpkgs.nixlore.dev>
References: <64931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64931#issuecomment-511945688
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace, I applied your patch, I'd originally grouped the `makeDesktopItem` with the other linux-specific dependencies but I don't feel strongly about that. Keeping the versions together does look like a definite improvement.
