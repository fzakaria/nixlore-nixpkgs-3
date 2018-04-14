From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-oldsessions: init at 0.10
Date: Sat, 14 Apr 2018 15:47:24 +0000
Message-ID: <38787.c381338350@nixpkgs.nixlore.dev>
In-Reply-To: <38787@nixpkgs.nixlore.dev>
References: <38787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38787#issuecomment-381338350
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau I suggest you create a `sagenb` overlay instead of trying to get these packages into Nixpkgs. I've checked the other PR's, and most packages haven't seen a release or commit in several years. Now, they may still be working, but without a passing test suite I don't think we should include this.
