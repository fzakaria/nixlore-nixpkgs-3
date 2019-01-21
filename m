From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conan doesn't build since it was updated to 1.6.0
Date: Mon, 21 Jan 2019 10:45:45 +0000
Message-ID: <45395.c456029624@nixpkgs.nixlore.dev>
In-Reply-To: <45395@nixpkgs.nixlore.dev>
References: <45395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45395#issuecomment-456029624
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, Nix does not work on Windows so some projects need something else. It'd be nice to be able to work on NixOS on projects that use Conan for this reason. My solution now is to have a duplicate Nix environment, but it might not be possible if the build system relies too much on Conan. But yeah that is another story...
