From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Automate_the_=E2=80=9CTechnical_details=E2=80=9D_section_of?= =?utf-8?q?_the_issue_template?=
Date: Fri, 29 Sep 2017 17:40:38 +0000
Message-ID: <29932.c333191562@nixpkgs.nixlore.dev>
In-Reply-To: <29932@nixpkgs.nixlore.dev>
References: <29932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29932#issuecomment-333191562
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this is definitely a good idea. I think there was similar discussion previously but I can't find it right now.

Homebrew calls it ```config```, maybe we can just put it as ```nix config``` for Nix 1.12. Ideally we could completely automate the process combining data from ```nix config``` and ```nix log``` into something like ```nix report-bug``` so everything is provided.
