From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell modules: Make 17.09 forwards compatible
Date: Mon, 05 Feb 2018 14:40:14 +0000
Message-ID: <34557.c363103461@nixpkgs.nixlore.dev>
In-Reply-To: <34557@nixpkgs.nixlore.dev>
References: <34557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34557#issuecomment-363103461
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah could you do `buildHaskellPackages ? null` instead?
