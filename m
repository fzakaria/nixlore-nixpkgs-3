From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option broken on lastest ustable
Date: Fri, 19 Oct 2018 15:00:47 +0000
Message-ID: <48655.c431393039@nixpkgs.nixlore.dev>
In-Reply-To: <48655@nixpkgs.nixlore.dev>
References: <48655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48655#issuecomment-431393039
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp this is a known issue when you run `nixos-option <invalid-option-name>` as `ipfs` is in the `services` namespace. I filed a patch (#48153) and it would be cool if it has more testers.
