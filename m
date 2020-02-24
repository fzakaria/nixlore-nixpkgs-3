From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow: command line flags not recognized by Bazel 2.0
Date: Mon, 24 Feb 2020 02:54:44 +0000
Message-ID: <77771.c590151784@nixpkgs.nixlore.dev>
In-Reply-To: <77771@nixpkgs.nixlore.dev>
References: <77771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77771#issuecomment-590151784
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai I'm currently bisecting the bazel build issue and will update when I figure out which dependency in master is causing the bazel 1 build to fail.
