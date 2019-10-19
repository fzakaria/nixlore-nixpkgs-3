From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stups: init at 1.1.21
Date: Sat, 19 Oct 2019 15:43:44 +0000
Message-ID: <71389.r304218598@nixpkgs.nixlore.dev>
In-Reply-To: <71389@nixpkgs.nixlore.dev>
References: <71389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71389#pullrequestreview-304218598
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it should be roughly 1 commit for one package (think in terms of cherry-picking commits across branches). It should look like:

```
maintainers: add mschuwalow
stups-berry: init at 1.0.28
stups-cli-support: init at 1.1.20
...
```
