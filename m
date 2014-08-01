From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default RestartSec for xserver
Date: Fri, 01 Aug 2014 11:58:21 +0000
Message-ID: <3426.c50876365@nixpkgs.nixlore.dev>
In-Reply-To: <3426@nixpkgs.nixlore.dev>
References: <3426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3426#issuecomment-50876365
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra right, I was trying to set it from a desktop manager service itself. From configuration.nix it works fine.

Shall we close or why do you think 200ms is good? If it's for tests, I think it's better from a user view point to set the default to 10s and 200ms in the tests or headless servers.
