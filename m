From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a solution to distribute `mongodb` despite its license restrictions
Date: Tue, 29 Sep 2026 03:38:11 +0000
Message-ID: <83433.c5883156246@nixpkgs.nixlore.dev>
In-Reply-To: <83433@nixpkgs.nixlore.dev>
References: <83433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83433#issuecomment-5883156246
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was just looking into this license and it sounds like scope of what needs to be made source-available is much larger than what the GPL/AGPL require.

Indeed. I commented on this in the latter paragraphs. Expanding the scope of the (A)GPL seems like the intended purpose of this license to me.

Note also for context that this is specifically RE: whether the license should be considered unfree. The point I was making was that the SSPL's requirement to open everything involved in providing your service should conceptually be no more unfree than the GPL's requirement to open every part involved in making your binary run. It's the same concept applied on a different level of abstraction – SaaS rather than "software as a binary artifact".  
IMV that makes it more restrictive than the (A)GPL in the same sense that the GPL is more restrictive than the MIT license. Neither of which become "unfree" in doing so because these restrictions exist to ensure that licensees can exercise the same freedoms which the licensor enjoys.

***

>> such that a user could run an instance of the service using the Service Source Code you make available.

Revisiting this 5 years later, the (deceptively) simple rule of "if you provide the software as a service, your users must also be able to run the service themselves" strikes me as weirdly desirable.

I think the SSPL goes a bit too far in requiring the source code be available for *every* part but only because that seems impractical/unnecessary, not because that stands in violation of a fundamental software freedom.
