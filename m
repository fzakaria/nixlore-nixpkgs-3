From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: add phoebus
Date: Mon, 18 Jan 2016 03:04:39 +0000
Message-ID: <11301.c172414141@nixpkgs.nixlore.dev>
In-Reply-To: <11301@nixpkgs.nixlore.dev>
References: <11301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11301#issuecomment-172414141
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar @the-kenny I fixed the build error when not using phoebus theme. I had the config by default set to "default" rather than null. Would it be okay to merge this? It would require some modification to #12339.
