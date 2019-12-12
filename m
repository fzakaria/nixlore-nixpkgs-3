From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nixos-option: fix evaluator to render a full submodule entry
Date: Thu, 12 Dec 2019 13:29:13 +0000
Message-ID: <75439.c565006881@nixpkgs.nixlore.dev>
In-Reply-To: <75439@nixpkgs.nixlore.dev>
References: <75439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75439#issuecomment-565006881
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof.... you're right, that was an avoidable mistake (it worked in my case due to a coincidence :/). Updated the code now. (I'd prefer to have the attribute printed when running `nixos-option users.users.ma27` tbh).

Regarding contributions from your side: feel free to open a PR against this branch on my fork :)
