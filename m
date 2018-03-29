From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging up libpostal
Date: Thu, 29 Mar 2018 00:57:32 +0000
Message-ID: <38024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38024
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to package up https://github.com/openvenues/libpostal, which uses `curl` during its make, to download an external file.

Does this mean when we turn this into a Nix expression, we can either A: put the external file as a nix dependency and change the libpostal expression to rely on that external file expression, or B: bring that external file with an extra `fetchUrl` call within the same libpostal expression?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38024
