From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: Completed missing meta.longDescription
Date: Mon, 15 Jul 2019 12:24:55 +0000
Message-ID: <64772.c511380699@nixpkgs.nixlore.dev>
In-Reply-To: <64772@nixpkgs.nixlore.dev>
References: <64772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64772#issuecomment-511380699
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Tiny) review per https://nixos.org/nixpkgs/manual/#sec-reviewing-contributions and top comment in https://raw.githubusercontent.com/NixOS/nixpkgs/master/.github/PULL_REQUEST_TEMPLATE.md .

* Notifying maintainers @primeos @lheckemann
* Not much to see here as it only touches the package's `meta.longDescription`.
* I like it as it helps people finding some well-known binaries in https://nixos.org/nixos/packages.html .  Yet, I have mixed feelings about it: This functionality could possibly be provided by using the `programs.sqlite` database (which is also queried by the `command-not-found` script).  However, such a concept should probably not be implemented in the course of the pull request at hand.
