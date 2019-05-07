From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.faker: fix build
Date: Tue, 07 May 2019 22:46:41 +0000
Message-ID: <61110.r234796923@nixpkgs.nixlore.dev>
In-Reply-To: <61110@nixpkgs.nixlore.dev>
References: <61110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61110#pullrequestreview-234796923
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build has a requirement for `freezegun` and why the build seems to be now failing.

Though this did fix the `rm: missing operand`.
