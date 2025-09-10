From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make the Erlang and Java grades optional for Mercury
Date: Wed, 10 Sep 2025 20:17:13 +0000
Message-ID: <74142.c3276373895@nixpkgs.nixlore.dev>
In-Reply-To: <74142@nixpkgs.nixlore.dev>
References: <74142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74142#issuecomment-3276373895
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching the erlang to use beamMinimalPackages.erlang will save around 1GB off the closure.
