From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cooldict: init at unstable-2019-10-29
Date: Tue, 10 Sep 2019 17:28:59 +0000
Message-ID: <68428.c530040332@nixpkgs.nixlore.dev>
In-Reply-To: <68428@nixpkgs.nixlore.dev>
References: <68428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68428#issuecomment-530040332
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Waiting for `cooldict` to remove its dependency on `ana`: zardus/cooldict#11 .

---

As of now, `cooldict` has a requirement on `ana`.

However, this should not be the case, and should be fixed; See issue referenced above.

For this package to build, I wrote an expression to have the `ana` package locally (as in NixOS/nixpkgs#68426).
