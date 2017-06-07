From: "aeph6Ee0" <aeph6Ee0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Declarative_systemd-nspawn_container_service_(Debian)_fails?= =?utf-8?q?_to_build_with_error:_attribute_=E2=80=98instances=E2=80=99_mis?= =?utf-8?q?sing?=
Date: Wed, 07 Jun 2017 15:46:45 +0000
Message-ID: <25097.c306836971@nixpkgs.nixlore.dev>
In-Reply-To: <25097@nixpkgs.nixlore.dev>
References: <25097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25097#issuecomment-306836971
X-GitHub-Login: aeph6Ee0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92: Thank you for resolving the issue in the master branch.
Could you consider backporting https://github.com/NixOS/nixpkgs/commit/522c16bd8669dd2d71fd4c01b2b2fe02a0a7a02c to the latest stable branch (17.03)? Otherwise, the nspawn module would be unusable until the next stable release.
