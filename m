From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dolphin "Unable to create io-slave. klauncher said: Unknown protocol 'baloosearch'."
Date: Sun, 08 Sep 2019 14:25:07 +0000
Message-ID: <68174.c529207419@nixpkgs.nixlore.dev>
In-Reply-To: <68174@nixpkgs.nixlore.dev>
References: <68174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68174#issuecomment-529207419
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should make sure that `dolphin` puts `baloo` in `propagatedUserEnvPkgs`; actually, anything that provides a `kservice` should.
