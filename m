From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between system-essential packages
Date: Mon, 16 Jan 2023 11:01:40 +0000
Message-ID: <55886.c1383868514@nixpkgs.nixlore.dev>
In-Reply-To: <55886@nixpkgs.nixlore.dev>
References: <55886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55886#issuecomment-1383868514
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hervyqa it's a different issue: it seems you're installing both the wrapped and unwrapped version of the same packages. I'd say there's something wrong with your configuration, but if you think otherwise open a new issue.
