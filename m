From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc is broken on armv7l-linux
Date: Thu, 04 Jan 2018 19:20:02 +0000
Message-ID: <33403.c355373441@nixpkgs.nixlore.dev>
In-Reply-To: <33403@nixpkgs.nixlore.dev>
References: <33403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33403#issuecomment-355373441
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dhess Could you post `config.log` from there or similar? I hope I can just change that triple in `lib/systems/parse.nix` instead of revering the revert.
