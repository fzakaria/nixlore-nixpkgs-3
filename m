From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 2.2.7 -> 2.4.0
Date: Wed, 02 Aug 2017 13:27:54 +0000
Message-ID: <27832.c319671774@nixpkgs.nixlore.dev>
In-Reply-To: <27832@nixpkgs.nixlore.dev>
References: <27832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27832#issuecomment-319671774
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Qt applications cannot be run from the store anymore, but need to be installed.

@FRidh is correct, Qt applications cannot be run from the store. What you are seeing is the expected behavior.
