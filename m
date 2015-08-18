From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overrideDerivation: fix meta handling
Date: Tue, 18 Aug 2015 08:25:13 +0000
Message-ID: <9312.c132118694@nixpkgs.nixlore.dev>
In-Reply-To: <9312@nixpkgs.nixlore.dev>
References: <9312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9312#issuecomment-132118694
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should keep using derivation not stdenv.mkDerivation .
