From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install unstable 16.03pre69762 fails
Date: Wed, 18 Nov 2015 14:43:20 +0000
Message-ID: <10230.c157733797@nixpkgs.nixlore.dev>
In-Reply-To: <10230@nixpkgs.nixlore.dev>
References: <10230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10230#issuecomment-157733797
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails for me too on generating `users-groups.json` but for another reason. It says that the directory `/run/users` does not exist but in fact it's right there.
