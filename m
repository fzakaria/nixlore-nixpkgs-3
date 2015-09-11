From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=E2=80=98openjdk-8u60b24=E2=80=99_upgrades_to_=E2=80=98open?= =?utf-8?q?jdk-8u60b24-bootstrap.tar.xz=E2=80=99?=
Date: Fri, 11 Sep 2015 20:45:37 +0000
Message-ID: <9743.c139657655@nixpkgs.nixlore.dev>
In-Reply-To: <9743@nixpkgs.nixlore.dev>
References: <9743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9743#issuecomment-139657655
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the ability to have the bootstrap tested as being buildable as
part of the release. This expression should be alive and built regularly to
ensure its possible to rebuild the bootstrap when JAVA changes are made.

On Wed, Sep 9, 2015, 02:44 Eelco Dolstra notifications@github.com wrote:

> Closed #9743 https://github.com/NixOS/nixpkgs/issues/9743 via ee83598
> https://github.com/NixOS/nixpkgs/commit/ee8359868831991f6cf3ca62d950d731c66796db
> .
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9743#event-404630833.
