From: "RX14" <RX14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crystal nix derivation broken?
Date: Tue, 14 Nov 2017 14:12:30 +0000
Message-ID: <31622.c344270801@nixpkgs.nixlore.dev>
In-Reply-To: <31622@nixpkgs.nixlore.dev>
References: <31622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31622#issuecomment-344270801
X-GitHub-Login: RX14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think just `ECR.embed("/path/to/empty/file")` would be a minimal reproduction for the crystal part of the code. It involves compiling and running a crystal program to process the ecr template while compiling the main example above.
