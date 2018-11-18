From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptio-ark: 0.9.6 -> 0.10.0
Date: Sun, 18 Nov 2018 19:37:14 +0000
Message-ID: <50597.c439719367@nixpkgs.nixlore.dev>
In-Reply-To: <50597@nixpkgs.nixlore.dev>
References: <50597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50597#issuecomment-439719367
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heavy changelog:

> Ark version 0.10.0 introduces a number of breaking changes. Before you upgrade to version 0.10.0, make sure to read the documentation on upgrading.

> * Switch from Config to BackupStorageLocation and VolumeSnapshotLocation CRDs, and new server flags
> * Reorganization of data in object storage

The rest of the release notes: https://github.com/heptio/ark/releases/tag/v0.10.0

Don't really know how to deal with this, but it should probably be mentioned in the release note for 19.03 because it will be a breaking change from 18.09 (shipping `heptio-ark` v0.9)
