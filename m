From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: add lib output
Date: Thu, 21 Nov 2019 18:19:19 +0000
Message-ID: <73803.r321090116@nixpkgs.nixlore.dev>
In-Reply-To: <73803@nixpkgs.nixlore.dev>
References: <73803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73803#pullrequestreview-321090116
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Do we have a way to list all the rust packages in hydra? I don't know about one, but it'd be nice to be able to check that landing this PR doesn't dramatically increase the number of failures.

Also, this probably needs release notes.

Reviewed-by: Ekleog <Ekleog@users.noreply.github.com>
