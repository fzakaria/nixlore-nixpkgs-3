From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 20.0 -> 20.1
Date: Wed, 08 Nov 2017 05:03:30 +0000
Message-ID: <31380.c342711851@nixpkgs.nixlore.dev>
In-Reply-To: <31380@nixpkgs.nixlore.dev>
References: <31380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31380#issuecomment-342711851
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for updating the pull request!

@LnL7 has deleted such attributes from *all packages* in #26797, and we won't reintroduce them without a reason. If you want to install one, you can use either `beam.interpreters.erlangR20_odbc` or `(erlangR20.override { odbcSupport = true; })`.

In order to merge this, there has to be one commit with the right message. You can edit the commits in the push request with `git rebase -i master` and then `git push -f`.
