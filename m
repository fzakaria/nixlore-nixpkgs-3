From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-shell -p agda` fails
Date: Mon, 18 Feb 2019 14:53:25 +0000
Message-ID: <55964.c464760266@nixpkgs.nixlore.dev>
In-Reply-To: <55964@nixpkgs.nixlore.dev>
References: <55964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55964#issuecomment-464760266
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error says that. "Cannot coerce set to a string" suggests that it's not a package but a set.  

Same thing occurs, I think ,  if you try:

`nix-shell -p haskellPackages`

Im not sure if it's possible to customise error messages like that.  Maybe someone else can chime in on that.

But the best way (apart from a better error message) to fix this issue is to add a section in the manual about how agda language support works; as it's currently undocumented
