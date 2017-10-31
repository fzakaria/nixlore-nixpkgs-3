From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages still refer to the old npm2nix generated package set
Date: Tue, 31 Oct 2017 13:30:12 +0000
Message-ID: <31032.c340762320@nixpkgs.nixlore.dev>
In-Reply-To: <31032@nixpkgs.nixlore.dev>
References: <31032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31032#issuecomment-340762320
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pikajude Git blame reveals that you added socket.io to the passthru of ghcjs. Could you clarify what its purpose is? By grepping over the Nixpkgs, I could not find any references to it.
