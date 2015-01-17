From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Add package: luakit
Date: Sat, 17 Jan 2015 14:13:32 +0000
Message-ID: <5805.c70368436@nixpkgs.nixlore.dev>
In-Reply-To: <5805@nixpkgs.nixlore.dev>
References: <5805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5805#issuecomment-70368436
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The postInstall doesn't get evaluated because you have overridden installPhase. Hence put the postInstall thing into installPhase.
