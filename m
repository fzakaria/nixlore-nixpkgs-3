From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add hypothesis 3.1
Date: Sun, 13 Mar 2016 13:30:02 +0000
Message-ID: <13876.c195957952@nixpkgs.nixlore.dev>
In-Reply-To: <13876@nixpkgs.nixlore.dev>
References: <13876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13876#issuecomment-195957952
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Often it is nicer to have one package, `hypothesis`, referring to one of the versions `hypothesis = hypothesis_3` e.g. Anyway, this is fine. Thanks.

Could you add `doCheck = false;` with a note that tests are not included in the archive. It has happened now a couple of times that tests could not be found and the default test runner would break.
