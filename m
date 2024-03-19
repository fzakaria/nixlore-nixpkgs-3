From: "eflanagan0" <eflanagan0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixpkgs-manual] wrapProgram needs clarification about required build input
Date: Tue, 19 Mar 2024 14:49:16 +0000
Message-ID: <57792.c2007385429@nixpkgs.nixlore.dev>
In-Reply-To: <57792@nixpkgs.nixlore.dev>
References: <57792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57792#issuecomment-2007385429
X-GitHub-Login: eflanagan0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have run into this issue when trying to execute `wrapProgram` within the `postInstall` hook of `stdenv.mkDerivation`.
