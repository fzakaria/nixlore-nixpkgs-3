From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: add phoebus
Date: Sat, 28 Nov 2015 19:31:29 +0000
Message-ID: <11301.c160330847@nixpkgs.nixlore.dev>
In-Reply-To: <11301@nixpkgs.nixlore.dev>
References: <11301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11301#issuecomment-160330847
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga I have tried locally to make this more generic, but it just doesn't feel right. The installPhase part is quite specific to phoebus, with no guarantee that it will be shared with other themes. It all depends on how the theme decides to package itself up, and there's no standard, so I am keeping this PR the way it is unless you have any more specific recommendations.
