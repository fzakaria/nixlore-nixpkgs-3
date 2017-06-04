From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtmanager: Fix python import error
Date: Sun, 04 Jun 2017 15:26:43 +0000
Message-ID: <26375.c306046993@nixpkgs.nixlore.dev>
In-Reply-To: <26375@nixpkgs.nixlore.dev>
References: <26375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26375#issuecomment-306046993
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the dependencies specified by `nativeBuildInputs` seem to provide a `site-packages` directory, so I guess it shouldn't be a problem for this package. Should I explicitly specify the packages I want to put in `PYTHONPATH` ?
