From: "oconnorr" <oconnorr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update create-gce.sh
Date: Thu, 28 Aug 2014 21:55:28 +0000
Message-ID: <3838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3838
X-GitHub-Login: oconnorr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Abstracting the BUCKET_NAME allows users of the script to easily build gce images in their through their own personal buckets.

gcutil is deprecated and gcloud compute is the replacement.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3838
base-commit: 844fd2553efb791197ca0cb9078cbcc4f441919f
