From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.confuse: init at 1.0.0
Date: Tue, 22 Oct 2019 21:30:21 +0000
Message-ID: <71263.c545164463@nixpkgs.nixlore.dev>
In-Reply-To: <71263@nixpkgs.nixlore.dev>
References: <71263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71263#issuecomment-545164463
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you switch the ordering of the commits? it won't evaluate if i checkout 500e9ef.

```
git rebase -i HEAD^^
# then switch the lines, save
```
