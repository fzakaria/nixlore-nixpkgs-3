From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Python: support installing wheels
Date: Tue, 26 Apr 2016 16:04:52 +0000
Message-ID: <15010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15010
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds support for installing wheels. The parameter format can be used to specify the source is a wheel.

While I imagine it would be possible to determine that it is a wheel and adjust the build process accordingly, the reason behind having an explicit option like this is because I would like to support Flit packages, and therefore a third option would be added, `format="flit"` (see https://github.com/NixOS/nixpkgs/issues/14945).

cc @grahamc @domenkozar

PS: here is already a first limitation of  https://github.com/NixOS/nixpkgs/pull/15001, we cannot link wheels.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15010
base-commit: ff6e194fc73ac7e9689c23b988f291f258113cd7
