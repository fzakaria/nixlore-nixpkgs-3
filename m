From: "davidism" <davidism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] werkzeug: patch reloader to find nix wrapped python scripts
Date: Mon, 15 Jul 2019 20:40:23 +0000
Message-ID: <33094.c511561226@nixpkgs.nixlore.dev>
In-Reply-To: <33094@nixpkgs.nixlore.dev>
References: <33094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33094#issuecomment-511561226
X-GitHub-Login: davidism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm reverting this in Werkzeug due to the number of unintended side effects of this change.
