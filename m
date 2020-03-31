From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pythonPackages.pyscf: init at 1.7.1
Date: Tue, 31 Mar 2020 19:12:20 +0000
Message-ID: <78872.c606818805@nixpkgs.nixlore.dev>
In-Reply-To: <78872@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872#issuecomment-606818805
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if this should be included in the main Nix repo. Right now the only reason for this package's existence is a plugin to `pythonPackages.qiskit-aqua`, but I've fixed that package so this isn't a strict requirement. Maybe Nix User Repository would be a better fit? I don't have strong feelings.

I think moving to the NUR is great for now. There is a lot going on with these package additions, and I'm not sure if either of us want to get it to that level of a "polished" shine.

If you do want to re-open this for nixpkgs I'll be happy to review it :)
