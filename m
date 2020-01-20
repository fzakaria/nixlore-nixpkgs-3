From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: 1.8.8 -> 1.11.0
Date: Mon, 20 Jan 2020 14:13:47 +0000
Message-ID: <77761.c576292186@nixpkgs.nixlore.dev>
In-Reply-To: <77761@nixpkgs.nixlore.dev>
References: <77761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77761#issuecomment-576292186
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais Taking a look at it now, I believe the `CMakeLists.txt` file has changed since I made that patch. I don't have access to a macOS machine to test building synergy. What are your thoughts on leaving the patch there for someone in the future who is interested in fixing this? It may be useful to them even though it doesn't apply, as I suspect that removing the patch, Synergy will still not build on Darwin.
