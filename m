From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow passing extra paths to non-python packages into python.buildEnv.
Date: Sat, 10 Sep 2016 10:25:52 +0000
Message-ID: <18273.c246104320@nixpkgs.nixlore.dev>
In-Reply-To: <18273@nixpkgs.nixlore.dev>
References: <18273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18273#issuecomment-246104320
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I'm not sure, but not filtering the results of `closePropagation` sounds dangerous to me... it seems like that could add a _lot_ of paths to the `buildEnv`. Not sure if that is actually a concern in practice though.
