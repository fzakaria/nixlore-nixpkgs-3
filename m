From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/python-test-driver: add an option to disable python linter
Date: Sun, 22 Dec 2019 18:04:31 +0000
Message-ID: <76171.c568288978@nixpkgs.nixlore.dev>
In-Reply-To: <76171@nixpkgs.nixlore.dev>
References: <76171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76171#issuecomment-568288978
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should pipe this through a warn somehow if that option is set, so it's really noticeable it should not be PRed as-is.
