From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caelestia-shell: 2.5.0 -> 2.6.0
Date: Sat, 19 Dec 2026 09:19:08 +0000
Message-ID: <604270.c7864521209@nixpkgs.nixlore.dev>
In-Reply-To: <604270@nixpkgs.nixlore.dev>
References: <604270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604270#issuecomment-7864521209
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219091908.Yz27PbR9ROX4RbJV6wgmCT-JJz1aWDA1m_Stxk1dbE4@z>

caelestia-cli fails to build
```

Executing pythonMetadataCheckPhase
No package metadata was found for caelestia-cli
This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation's pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.
```
