From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Adding some Jane Street packages at version 0.9 (in progress)
Date: Sun, 07 May 2017 11:01:42 +0000
Message-ID: <25534.c299698034@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534#issuecomment-299698034
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `newOcamlJaneBuilder` was actually not working when building packages with dependencies. I've changed it to something reproducing what @vbgl did in his derivation of `base`.
