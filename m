From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Werkzerg reloader crashes due to Nix wrapped scripts
Date: Thu, 14 Feb 2019 00:05:57 +0000
Message-ID: <33093.c463427896@nixpkgs.nixlore.dev>
In-Reply-To: <33093@nixpkgs.nixlore.dev>
References: <33093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33093#issuecomment-463427896
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samdroid-apps If you want, you can make a PR which adds the upstream fix (https://github.com/pallets/werkzeug/pull/1242) as a patch to our Werkzeug expression. Alternatively, we can wait until a new version is released.
