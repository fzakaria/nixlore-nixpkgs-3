From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.azure-mgmt-storage: 7.0.0 -> 7.1.0
Date: Thu, 23 Jan 2020 00:37:14 +0000
Message-ID: <78301.c577452563@nixpkgs.nixlore.dev>
In-Reply-To: <78301@nixpkgs.nixlore.dev>
References: <78301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78301#issuecomment-577452563
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

at the very least, if a package does semver, you should `package~=X.Y` so that you can get a compatible range. For azure-mgmt-storage, that would be `azure-mgmt-storage~=7.0` which would translate to -> `azure-mgmt-storage>=7.0,<8`
