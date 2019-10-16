From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] bepasty: add setuptools
Date: Wed, 16 Oct 2019 11:28:19 +0000
Message-ID: <71218.c542655734@nixpkgs.nixlore.dev>
In-Reply-To: <71218@nixpkgs.nixlore.dev>
References: <71218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71218#issuecomment-542655734
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it not be sufficient for `setuptools` to go in `buildInputs` (as opposed to `propagatedBuildInputs`)?
