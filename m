From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove placeholder usage
Date: Wed, 28 Mar 2018 16:43:53 +0000
Message-ID: <37860.c376954636@nixpkgs.nixlore.dev>
In-Reply-To: <37860@nixpkgs.nixlore.dev>
References: <37860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37860#issuecomment-376954636
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah evaluation is lazy if you are using ```nix-env -iA```. Unfortunately lots of people are still in the habit of using ```nix-env -i```. Since it's still supported we aim to not break evaluation (although this is a special case because it will evaluate under Nix 2.0 which OfBorg and Hydra are on).
