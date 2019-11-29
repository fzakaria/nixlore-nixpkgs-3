From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java-service-wrapper: init at 3.5.41
Date: Fri, 29 Nov 2019 23:19:16 +0000
Message-ID: <67824.r324866790@nixpkgs.nixlore.dev>
In-Reply-To: <67824@nixpkgs.nixlore.dev>
References: <67824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67824#pullrequestreview-324866790
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you locate it under `pkgs/tools/system` ? + move it accordingly in all-packages.nix
It's similar to a tool like `undaemonize` IMO and still better than top-level misc :)
