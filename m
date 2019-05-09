From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalafmt: 2.0.0-RC5 -> 2.0.0-RC7
Date: Thu, 09 May 2019 17:30:28 +0000
Message-ID: <61153.c490995055@nixpkgs.nixlore.dev>
In-Reply-To: <61153@nixpkgs.nixlore.dev>
References: <61153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61153#issuecomment-490995055
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you also use the opportunity to fix, please?
```nix
  nativeBuildInputs = [ makeWrapper ];
  buildInputs = [ jdk deps ];
```
