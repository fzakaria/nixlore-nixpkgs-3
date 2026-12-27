From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: update all packages
Date: Sun, 27 Dec 2026 13:54:23 +0000
Message-ID: <605188.c8121961726@nixpkgs.nixlore.dev>
In-Reply-To: <605188@nixpkgs.nixlore.dev>
References: <605188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605188#issuecomment-8121961726
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227135423.FAYqkyI3ccBCUayJJW_RFqkGO2LvY6eOLCiDPClI0Go@z>

fwiw this PR bumps to the versions that fix CVE-2026-126533 and  CVE-2026-124275 as per their security advisory notices:

* https://discuss.kubernetes.io/t/security-advisory-cve-2026-126533-crafted-owner-references-can-disclose-the-garbage-collectors-service-account-token/35805
* https://discuss.kubernetes.io/t/security-advisory-cve-2026-124275-kube-apiserver-remote-code-execution-via-data-race/35804
