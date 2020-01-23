From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.azure-mgmt-storage: 7.0.0 -> 7.1.0
Date: Thu, 23 Jan 2020 01:43:42 +0000
Message-ID: <78301.c577467256@nixpkgs.nixlore.dev>
In-Reply-To: <78301@nixpkgs.nixlore.dev>
References: <78301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78301#issuecomment-577467256
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamadorueda  you can trust in the `azure-sdk` packages, but I wouldn't trust the entire azure ecosystem. Namely `azure-cli` and `azureml*` do not follow semver. but most `azure-mgmt*` and `azure-*`(azure-sdk) package do.
