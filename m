From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: allow unsetting the --buildtype flag
Date: Tue, 24 Mar 2020 14:51:01 +0000
Message-ID: <82264.c603284411@nixpkgs.nixlore.dev>
In-Reply-To: <82264@nixpkgs.nixlore.dev>
References: <82264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82264#issuecomment-603284411
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I be directing it into `staging` or `staging-next`?

`staging` is the place where mass-rebuilds are accumulated so it should go there. Once in a while, commits from `staging` are merged to `staging-next` and once the CI rebuilds the world on there, it is merged to `master`.
