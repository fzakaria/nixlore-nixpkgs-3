From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pre-commit and its dependencies
Date: Fri, 26 Oct 2018 16:41:09 +0000
Message-ID: <49163.r168907491@nixpkgs.nixlore.dev>
In-Reply-To: <49163@nixpkgs.nixlore.dev>
References: <49163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49163#pullrequestreview-168907491
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please split up these changes into multiple commits.

Precisely like:

- add yourself to the maintainers list
```
maintainers: add name
```

- one each for package initialization 
```
pkg-name: init at version
```
Also preferably with its dependents preceding pre-commit.

##### More can be seen in [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md)
