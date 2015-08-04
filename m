From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium doesn't see WideVine component needed by Netflix, even if enabled
Date: Tue, 04 Aug 2015 18:24:00 +0000
Message-ID: <8479.c127700562@nixpkgs.nixlore.dev>
In-Reply-To: <8479@nixpkgs.nixlore.dev>
References: <8479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8479#issuecomment-127700562
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With f098967 applied, the widevine plugin should show up in chrome://plugins, but netflix is still unhappy.  I also applied #8560 and was able to get NaCl working (naclbox games work, for instance), but unfortunately that also does not fix netflix. I don't really know how to debug widevine any further at the moment... any clues would be very welcome.
