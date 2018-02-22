From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: disable sound by default, if stateVersion >= 18.03
Date: Thu, 22 Feb 2018 20:20:56 +0000
Message-ID: <35355.c367809446@nixpkgs.nixlore.dev>
In-Reply-To: <35355@nixpkgs.nixlore.dev>
References: <35355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35355#issuecomment-367809446
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed the error of how I was using mkIf in 473cfed (my nixos module system skills are rusty :(), and the missing defaultText in f372898. Fortunately, this will all be squash-merged, so nobody will have to look at my erroneous intermediate commits.

Now I'm waiting for @fpletz and @vcunat to say what they think about getting this into 18.03.
