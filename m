From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: impure path when trying to build opencv with cuda
Date: Sat, 22 Apr 2017 14:48:44 +0000
Message-ID: <21994.c296378220@nixpkgs.nixlore.dev>
In-Reply-To: <21994@nixpkgs.nixlore.dev>
References: <21994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21994#issuecomment-296378220
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc opencv maintainers @viric @flosse
Maybe patch opencv's CMakeLists to stop it from using libraries in /lib/ is a possible solution?
