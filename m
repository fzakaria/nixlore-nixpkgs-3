From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Sat, 28 Apr 2018 11:01:09 +0000
Message-ID: <39482.c385166178@nixpkgs.nixlore.dev>
In-Reply-To: <39482@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#issuecomment-385166178
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dontUseCmakeConfigure can be set to avoid the cmake hook: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L92
