From: "Pauan" <Pauan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incredibly ugly font rendering in NixOS when anti-aliasing is disabled
Date: Thu, 05 Oct 2017 00:17:00 +0000
Message-ID: <30085.c334325076@nixpkgs.nixlore.dev>
In-Reply-To: <30085@nixpkgs.nixlore.dev>
References: <30085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30085#issuecomment-334325076
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth I have finished compiling the patch, and I have confirmed that the patch completely fixes the problem!

Before: https://i.imgur.com/7TTNu20.png
After: https://i.imgur.com/QXQJrRI.png

I have glorious, crystal-clear and crisp fonts again! Thank you so much!

This isn't a very good long-term solution, but for the moment I'm very happy.

P.S. The fonts in Firefox's UI are still bad, but everything else is good, so I assume it's a Firefox-specific problem, and not related to Freetype.
