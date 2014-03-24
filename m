From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Mon, 24 Mar 2014 17:59:14 +0000
Message-ID: <2020.c38478315@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38478315
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, from what I found before, infinality should be a patent-free alternative to the other patent-encumbered color filtering in freetype. I'm no lawyer, but I believe the state is that infinality provides that custom color filtering mentioned in http://freetype.org/patents.html (in fact you can override the parameters by env vars).
