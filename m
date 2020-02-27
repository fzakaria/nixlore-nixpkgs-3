From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Thu, 27 Feb 2020 07:00:34 +0000
Message-ID: <70910.c591814923@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-591814923
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha true, but once my PR's get merged they will! I agree with you in principal (I have migrated all of my active projects to tf2) however, several libraries like Sonnet 1, Deepmind's graph neural network library (the name escapes me), Deeplabcut, all depend on tf1 and are unlikely to be updated. I also have a PR for adding a configurable bazel build with bazel 1 #81033, so I don't see the harm in having a legacy tensorflow implementation, we could even add a separate tensorflow_1 derivation.
