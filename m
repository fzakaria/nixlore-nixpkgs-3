From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mpld3: init at 0.3
Date: Sat, 05 Oct 2019 13:12:13 +0000
Message-ID: <70457.r297791028@nixpkgs.nixlore.dev>
In-Reply-To: <70457@nixpkgs.nixlore.dev>
References: <70457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70457#pullrequestreview-297791028
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Your commit message for a python package is mixed up here.

It should be
```
package_attribute: init at version
```

so this would be
```
pythonPackages.mpld3: init at 0.3
```
