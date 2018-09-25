From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numpy, scipy: Fix some nativeBuildInputs
Date: Tue, 25 Sep 2018 18:12:00 +0000
Message-ID: <47355.c424446380@nixpkgs.nixlore.dev>
In-Reply-To: <47355@nixpkgs.nixlore.dev>
References: <47355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47355#issuecomment-424446380
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I left `pycheck` in `checkInputs` for now and just moved `gfortran`. But yes, longer term `checkInputs` doesn't scale :/. I recall there is an issue on this.
