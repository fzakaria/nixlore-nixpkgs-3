From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backblaze-b2: 4.7.1 -> 5.0.4
Date: Sun, 20 Dec 2026 20:06:08 +0000
Message-ID: <605180.c7893635158@nixpkgs.nixlore.dev>
In-Reply-To: <605180@nixpkgs.nixlore.dev>
References: <605180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605180#issuecomment-7893635158
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build on staging-next

```

Executing pythonMetadataCheckPhase
No package metadata was found for backblaze-b2
This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation's pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.

```
