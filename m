From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nibabel: unbreak tests/package
Date: Fri, 10 Jan 2020 23:33:36 +0000
Message-ID: <77472.c573246479@nixpkgs.nixlore.dev>
In-Reply-To: <77472@nixpkgs.nixlore.dev>
References: <77472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77472#issuecomment-573246479
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my main concern is: Under normal usage of this library, is it still actually broken for arm?

just because we disable a test, doesn't mean that everyone is okay; those tests might be revealing that the package makes some assumptions which are broken on arm.

at the very least, please comment why those tests are disabled :)
