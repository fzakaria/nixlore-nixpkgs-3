From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obinskit: init at 1.1.1
Date: Tue, 29 Oct 2019 00:24:01 +0000
Message-ID: <71259.r308215286@nixpkgs.nixlore.dev>
In-Reply-To: <71259@nixpkgs.nixlore.dev>
References: <71259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71259#pullrequestreview-308215286
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please set
```
dontConfigure = true;
dontBuild = true;
```

as the build fails trying to run these phases.

Also see my suggestion about using `makeWrapper` and the use of aliases in this pr.
