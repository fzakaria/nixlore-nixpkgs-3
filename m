From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: 3.4 -> 3.5
Date: Thu, 05 Apr 2018 18:27:40 +0000
Message-ID: <38308.c379032927@nixpkgs.nixlore.dev>
In-Reply-To: <38308@nixpkgs.nixlore.dev>
References: <38308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38308#issuecomment-379032927
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's probably this line, but i am not sure about how `nativeBuildInputs` should behave: https://github.com/NixOS/nixpkgs/blob/a4581f521dac24e44e83def0335457e3caba7e04/pkgs/development/libraries/librsvg/default.nix#L26
