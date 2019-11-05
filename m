From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.cachy: 0.2.0 -> 0.3.0
Date: Tue, 05 Nov 2019 13:30:00 +0000
Message-ID: <72445.c549822955@nixpkgs.nixlore.dev>
In-Reply-To: <72445@nixpkgs.nixlore.dev>
References: <72445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72445#issuecomment-549822955
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding poetry again. In the future pip will support self-hosting backends, so the `PYTHONPATH` part can be removed as soon as `poetry` implements it.
https://discuss.python.org/t/pep-517-backend-bootstrapping/789
