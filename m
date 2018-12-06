From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assaultcube: fix version schema
Date: Thu, 06 Dec 2018 01:15:33 +0000
Message-ID: <51423.c444712086@nixpkgs.nixlore.dev>
In-Reply-To: <51423@nixpkgs.nixlore.dev>
References: <51423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51423#issuecomment-444712086
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak Can you elaborate on what this will correct?

From looking at the changes I can discern that `version` now matches nixpkgs guidelines.
Though that has unintended issues for nix-env users apparently.
