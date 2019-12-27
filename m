From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyramid: make the dependency on Sphinx optional
Date: Fri, 27 Dec 2019 23:07:18 +0000
Message-ID: <76593.c569361205@nixpkgs.nixlore.dev>
In-Reply-To: <76593@nixpkgs.nixlore.dev>
References: <76593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76593#issuecomment-569361205
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a solution could be to just move the "docs" dependencies to the `buildInputs`.
