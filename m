From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atd not starting
Date: Fri, 10 Nov 2017 16:31:57 +0000
Message-ID: <31485.c343520899@nixpkgs.nixlore.dev>
In-Reply-To: <31485@nixpkgs.nixlore.dev>
References: <31485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31485#issuecomment-343520899
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS test seems to be working on that revision (```nix-build nixos/tests/atd.nix```). Not sure if that means something imperative happened to your system, or there is a race condition bug somewhere :-/
