From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: fix dependencies
Date: Tue, 22 Oct 2019 11:21:49 +0000
Message-ID: <71656.c544915295@nixpkgs.nixlore.dev>
In-Reply-To: <71656@nixpkgs.nixlore.dev>
References: <71656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71656#issuecomment-544915295
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following works fine:
```
nix run -f . pipenv
pipenv install pip==18.0
pipenv shell
pip --version
```
