From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: allow custom environment variables to be set
Date: Wed, 24 May 2017 03:16:46 +0000
Message-ID: <20822.c303606500@nixpkgs.nixlore.dev>
In-Reply-To: <20822@nixpkgs.nixlore.dev>
References: <20822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20822#issuecomment-303606500
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing to note is that you can do away with ```passthru```, ```meta```, and ```buildInputs``` once you have this (for the arguments to buildEnv).
