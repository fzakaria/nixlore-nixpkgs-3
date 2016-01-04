From: "jefdaj" <jefdaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Big update to R packages!
Date: Mon, 04 Jan 2016 21:44:21 +0000
Message-ID: <12145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12145
X-GitHub-Login: jefdaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added Bioconductor data (annotation and experiment) packages, updated all R package lists, and added a shell script to automate future updates. It seems to work but is big and messy, so may need debugging. I tried not to step on anybody's toes, but did refactor the IRKernel stuff a little to make the format match the others so the script updates it properly. Also renamed the update-related files to `update-r-packages.{nix,R,sh}` for clarity.

One thing I haven't done yet is run the script on the entire package set, because my machine is terribly slow. Would appreciate if someone could try it and update/report back!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12145
base-commit: b9e4cc83faf70877d90ae901214e91951fe98446
