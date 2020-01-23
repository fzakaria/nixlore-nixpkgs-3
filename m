From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.azure-mgmt-storage: 7.0.0 -> 7.1.0
Date: Thu, 23 Jan 2020 01:26:15 +0000
Message-ID: <78301.c577463565@nixpkgs.nixlore.dev>
In-Reply-To: <78301@nixpkgs.nixlore.dev>
References: <78301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78301#issuecomment-577463565
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you want to keep it in `python-modules`, then it has to be compatible with the rest of the package set. You can only really reach for an overlay if you're going to package it as an application outside of python-modules
