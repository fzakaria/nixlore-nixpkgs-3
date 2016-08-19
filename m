From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: Fixed-point combinator
Date: Fri, 19 Aug 2016 13:37:54 +0000
Message-ID: <17428.c241020458@nixpkgs.nixlore.dev>
In-Reply-To: <17428@nixpkgs.nixlore.dev>
References: <17428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17428#issuecomment-241020458
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's denote `.` the root of nixpkgs attributes hierarchy. We then have `.pythonNew.python`.

If you want something more flat, we could even go with `.cpython35.django`.
In this case, `.python35` would be a package set augmented with utilities like `withPackages` and `buildEnv`. The real python interpreter would be located in `.cpython35.python`.

How badly would we break nixpkgs with this scheme ?
