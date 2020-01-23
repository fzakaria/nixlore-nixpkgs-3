From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] b2sdk: Add b2sdk python module.
Date: Thu, 23 Jan 2020 21:42:43 +0000
Message-ID: <78116.r347627346@nixpkgs.nixlore.dev>
In-Reply-To: <78116@nixpkgs.nixlore.dev>
References: <78116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78116#pullrequestreview-347627346
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please add tests, checkout from github if you have to. These are important when bumping dependencies.

Also, your commit message should be:
```
pythonPackages.b2sdk: init at 1.0.2
```
to conform to contributing guidelines
