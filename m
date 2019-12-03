From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman-notify: 2014-06-23 -> 2019-10-05
Date: Tue, 03 Dec 2019 22:48:14 +0000
Message-ID: <74321.r326500919@nixpkgs.nixlore.dev>
In-Reply-To: <74321@nixpkgs.nixlore.dev>
References: <74321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74321#pullrequestreview-326500919
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

See comments.
Please also add `strictDeps = false;` as the gobject-introspection setup-hook doesn't work with it.
And with a comment to #56943.
