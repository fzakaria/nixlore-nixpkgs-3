From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update kernel in release-16.03
Date: Sun, 06 Nov 2016 22:49:54 +0000
Message-ID: <20226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20226
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the kernel in branch release-16.03 is not up to date. Could the following commits be cherry-picked from master into release-16.03?

commit 4489454b83ccf519f516dcfcc073a450a4fa8ac7
Author: Tim Steinbach <tim@nequissimus.com>
Date:   Sat Oct 22 12:10:34 2016 -0400

    linux: 4.4.26 -> 4.4.27

commit 1af5b2a80c48d3536585a784baf8b7d73c70868d
Author: Tim Steinbach <tim@nequissimus.com>
Date:   Sun Oct 30 10:29:37 2016 -0400

    linux: 4.4.27 -> 4.4.28

commit ef1a188e079d6ae2a68d400eefc2104b159548e7
Author: Eelco Dolstra <edolstra@gmail.com>
Date:   Tue Nov 1 11:31:00 2016 +0100

    linux: 4.4.28 -> 4.4.30

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20226
