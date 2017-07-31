From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchnixpkgs: init
Date: Mon, 31 Jul 2017 15:04:38 +0000
Message-ID: <26802.c319095032@nixpkgs.nixlore.dev>
In-Reply-To: <26802@nixpkgs.nixlore.dev>
References: <26802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26802#issuecomment-319095032
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing because this won't go in.

Regarding the discussion on patching Nixpkgs. If you make it a Nixpkgs feature you end up with recursion like you've shown here so if we don't want that then I suppose the only option is to make it a Nix feature.
