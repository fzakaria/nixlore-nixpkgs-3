From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs manual TOC lacks language-specific subsections
Date: Sat, 25 Apr 2020 13:46:35 +0000
Message-ID: <85956.c619382147@nixpkgs.nixlore.dev>
In-Reply-To: <85956@nixpkgs.nixlore.dev>
References: <85956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85956#issuecomment-619382147
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back in October I reorganized the manual. Those changes were backported to 19.09 so it should not come as a surprise.

Anyway, part of it was to reduce the main TOC size because of the noise in it. Certain sections are significantly larger (Haskell, Python) than others producing also many more entries. It doesn't make sense then to bother a reader with all kinds of details of a specific builder at that point when they are still navigating. Those sections should have their own TOC's but good luck fixing that.

Given there was not much feedback it is how it is now. I think the Builders part may be split into multiple parts because of its size and the level of nesting, but really, its the mixture of types of information that's the problem here.

Note the same changes were made at the time to the NixOS manual.
