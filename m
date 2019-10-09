From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioinflux: init at 0.9.0
Date: Wed, 09 Oct 2019 15:19:36 +0000
Message-ID: <70840.c540049771@nixpkgs.nixlore.dev>
In-Reply-To: <70840@nixpkgs.nixlore.dev>
References: <70840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70840#issuecomment-540049771
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this has your other PR in it, I would just close the other one, and keep this one.

Also, can you please squash your commits so that they just related to the two packages, commit history should look like:
```
pythonPackages.ciso8601: init at <ver>
pythonPackages.aioinflux: init at 0.9.0
```
