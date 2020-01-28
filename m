From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 1.2.1 -> 2.0.0
Date: Tue, 28 Jan 2020 14:34:29 +0000
Message-ID: <76851.c579274289@nixpkgs.nixlore.dev>
In-Reply-To: <76851@nixpkgs.nixlore.dev>
References: <76851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76851#issuecomment-579274289
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I'm not willing to take on that responsibility alone either. I already probably shouldn't be in tensorflow's maintainer list, as I only maintain it on an as-needed (as in when I personally need it) basis. Still, I think we, as a community, should. Tensorflow is the biggest consumer of bazel in nixpkgs. In fact, its close to the only one. Its also very popular.

Hopefully someone interested in keeping tensorflow running will take you up on the offer and add themselves to the bazel maintainer list. They can then test tensorflow on new bazel releases, but they should get reasonable time to do so before merging a new bazel release.
