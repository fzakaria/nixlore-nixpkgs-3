From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why are there two wpa_supplicant option sets?
Date: Fri, 03 Feb 2017 10:17:48 +0000
Message-ID: <22401.c277212450@nixpkgs.nixlore.dev>
In-Reply-To: <22401@nixpkgs.nixlore.dev>
References: <22401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22401#issuecomment-277212450
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, never noticed. It appears the supplicant module was introduced in c6b2365e9a3f95e2665f8c518781bc007aa055f8, with no motivation as to why we need another module for the same service. I would say get rid of it.
