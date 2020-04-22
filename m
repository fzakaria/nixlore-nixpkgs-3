From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] pythonPackages.{namedlist, ludios_wpull}: mark broken only on Python 3.8
Date: Wed, 22 Apr 2020 05:44:18 +0000
Message-ID: <85533.r397858908@nixpkgs.nixlore.dev>
In-Reply-To: <85533@nixpkgs.nixlore.dev>
References: <85533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85533#pullrequestreview-397858908
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`disabled` needs to be passed to `buildPythonPackage`, but not as part of `meta`.
