From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell dictionary
Date: Sat, 21 Sep 2013 22:09:29 +0000
Message-ID: <1000.c24871656@nixpkgs.nixlore.dev>
In-Reply-To: <1000@nixpkgs.nixlore.dev>
References: <1000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1000#issuecomment-24871656
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that, until recently, aspell would only work if installed with nix-env. This changed in https://github.com/NixOS/nixos/commit/0192c027203efa9b7b4d6516d8d5ae322e76c6bd so that it'd work from any profile (system, default, user).
