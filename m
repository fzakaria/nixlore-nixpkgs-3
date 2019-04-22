From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Mermaid and mmdc
Date: Mon, 22 Apr 2019 20:46:34 +0000
Message-ID: <60057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60057
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Mermaid](https://mermaidjs.github.io/) generates diagrams and flowcharts from text in a similar manner as markdown. Typically the required component is `mmdc`, which is the binary that generates images from the markup representation.

GitLab [natively generates](https://docs.gitlab.com/ee/user/markdown.html#mermaid) Mermaid diagrams. Emacs has [a mode](https://github.com/abrochard/mermaid-mode/tree/06beffbbadc4ed25d22f82d377e92f47d79588fd) for it that supports local rendering. Support for GitHub does not exist yet but is [highly demanded](https://github.com/github/markup/issues/533) and is seeing some upstream support. Being able to install it on NixOS would be useful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60057
