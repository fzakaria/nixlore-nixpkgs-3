From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package and deps available as a substitutes can't be built from source
Date: Wed, 12 Dec 2018 02:34:18 +0000
Message-ID: <51745.c446439449@nixpkgs.nixlore.dev>
In-Reply-To: <51745@nixpkgs.nixlore.dev>
References: <51745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51745#issuecomment-446439449
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a little bit surprising that something would work **with** sandboxing but not without it. I would expect everything that works with sandboxing to work without sandboxing, but not the other way around. I would assume it's picking up something in /usr?
