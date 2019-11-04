From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Do Not Merge [yet]] Update jupyterlab
Date: Mon, 04 Nov 2019 02:30:11 +0000
Message-ID: <67423.r310861307@nixpkgs.nixlore.dev>
In-Reply-To: <67423@nixpkgs.nixlore.dev>
References: <67423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67423#pullrequestreview-310861307
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this can be simplified greatly now that we have jsonschema-3.1 in nixpkgs. I would suggest retaining this as a python-module, and getting rid of the overlays & various changes to top-level & python-modules/packages that are no longer necessary. Thanks for the work updating this!
