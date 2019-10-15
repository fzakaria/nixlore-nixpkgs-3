From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ansible: add support for hcloud
Date: Tue, 15 Oct 2019 18:03:47 +0000
Message-ID: <71112.c542334969@nixpkgs.nixlore.dev>
In-Reply-To: <71112@nixpkgs.nixlore.dev>
References: <71112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71112#issuecomment-542334969
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The general approach with Python packages is to use composition using `python3.withPackages`. Please have a look in the Nixpkgs manual for examples.
