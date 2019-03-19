From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Feature Request] Live migration of nixos containers
Date: Tue, 19 Mar 2019 15:19:00 +0000
Message-ID: <57907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57907
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like [CRIU for docker](https://criu.org/Docker) or vMotion for VMware would be nice for nix containers. In summary, this would allow a user to migrate containers to different hosts without interruption. The container would have to be bootstrapped most likely via snapshot and restored on another system.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57907
