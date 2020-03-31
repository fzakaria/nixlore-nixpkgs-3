From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: init at 1.2.1
Date: Tue, 31 Mar 2020 12:47:34 +0000
Message-ID: <75527.c606604954@nixpkgs.nixlore.dev>
In-Reply-To: <75527@nixpkgs.nixlore.dev>
References: <75527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75527#issuecomment-606604954
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this was quite a challenge, but was able to update to `1.1.1` and rebase package. I had learned quite a bit about haskell packaging, and also described in `default.nix` how i generated some files. It's still quite a manual process to get all the versions right, but i think (and hope) it should not break on update of haskell packages.

I can confirm that executables run, but i did not do any additional testing yet. So if someone has time it would be nice to check if everything works as expected.
