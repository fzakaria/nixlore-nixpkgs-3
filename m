From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: fix unknown compiler error
Date: Thu, 14 Nov 2019 21:53:55 +0000
Message-ID: <73423.c554097701@nixpkgs.nixlore.dev>
In-Reply-To: <73423@nixpkgs.nixlore.dev>
References: <73423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73423#issuecomment-554097701
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing is we don't even CI i686-linux. So we don't even check we're breaking things, while having this artifact being a channel blocker.
