From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move namePrefix="" python packages out of python-packges.nix
Date: Wed, 31 Jul 2013 12:02:47 +0000
Message-ID: <794.c21856886@nixpkgs.nixlore.dev>
In-Reply-To: <794@nixpkgs.nixlore.dev>
References: <794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/794#issuecomment-21856886
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means that all elements of pythonXYPackages have the version of their interpreter baked into their name, right? In that case, having those packages visible in the global namespace is fine.
