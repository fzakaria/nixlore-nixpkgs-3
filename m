From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update message to reflect nix 2.0 availability of imperative nix-update
Date: Sun, 04 Mar 2018 10:14:25 +0000
Message-ID: <36123.c370217380@nixpkgs.nixlore.dev>
In-Reply-To: <36123@nixpkgs.nixlore.dev>
References: <36123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36123#issuecomment-370217380
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, I should have added a dash in front as it does not apply to Nixos but to other operating systems nixpkgs can be used with. Fixed it, and added a suggestion how the user may find out which version of Nix he or she is using.

(note to others: This is the message that gets printed when the Nix version is too old to evaluate it. The new nix command offers its own proper upgrade capability, so the user should be prompted to use that instead of other options.)
