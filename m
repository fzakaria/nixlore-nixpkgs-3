From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make /var/empty immutable (with chattr +i)
Date: Tue, 06 Sep 2016 16:00:32 +0000
Message-ID: <18365.c244999434@nixpkgs.nixlore.dev>
In-Reply-To: <18365@nixpkgs.nixlore.dev>
References: <18365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18365#issuecomment-244999434
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a side note: lots of these `mkdir -m` commands claim to be idempotent, but they're really not since permissions are not reset if directory exists.
