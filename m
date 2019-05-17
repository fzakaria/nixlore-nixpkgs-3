From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbdime: init at 1.0.6
Date: Fri, 17 May 2019 02:26:52 +0000
Message-ID: <61606.c493295876@nixpkgs.nixlore.dev>
In-Reply-To: <61606@nixpkgs.nixlore.dev>
References: <61606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61606#issuecomment-493295876
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

better use nix run nixpkgs.nix-review. As for the tox testing, nixpkgs' hypothesis seems to remove the tox.ini . IIRC, you can look into the tox.ini and run the test directly in the checkPhase.
