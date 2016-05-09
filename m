From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: change source url
Date: Mon, 09 May 2016 18:01:00 +0000
Message-ID: <15327.c217940342@nixpkgs.nixlore.dev>
In-Reply-To: <15327@nixpkgs.nixlore.dev>
References: <15327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15327#issuecomment-217940342
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't `fetchurl` against a GitHub archive not very stable? Why not `fetchFromGitHub`, which handles the potentially nondeterministic archives for you?
