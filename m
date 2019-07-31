From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passff-host: fix native messaging manifest path
Date: Wed, 31 Jul 2019 05:29:17 +0000
Message-ID: <65488.r268791267@nixpkgs.nixlore.dev>
In-Reply-To: <65488@nixpkgs.nixlore.dev>
References: <65488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65488#pullrequestreview-268791267
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I do believe it's better to install these manually, but can you make symlinks for
the other paths as well?

* https://github.com/passff/passff-host/blob/master/src/install_host_app.sh#L31
