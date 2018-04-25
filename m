From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Wed, 25 Apr 2018 23:55:19 +0000
Message-ID: <39464.r115388798@nixpkgs.nixlore.dev>
In-Reply-To: <39464@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#pullrequestreview-115388798
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Apart from the python default `doCheck` value change that doesn't depend on `config.doCheckByDefault`, I think this shouldn't break anything when `config.doCheckByDefault` is set to false, and that it's a good path forward. That said I don't know much about some parts of the code touched here, so… :)
