From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move note from COPYING into new file COPYING-NOTICE
Date: Sun, 15 Jul 2018 18:33:42 +0000
Message-ID: <43575.c405109305@nixpkgs.nixlore.dev>
In-Reply-To: <43575@nixpkgs.nixlore.dev>
References: <43575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43575#issuecomment-405109305
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I am very well aware of that :-)

What I could imagine is that there would be a top level COPYING or COPYING-NOTICE file (doesn't really matter that much, as long as it is clarified in the README) and that each recipe at the top has some SPDX identifier identifiying the license of the recipe itself. This can be complete independent from the declared license of the package. Document that in the README (and include the policy of what licenses are OK for *recipes* in nixpkgs) and it should be fine.

In my experience these things cannot be automated perfectly and just serve as a hint to help find possible license problems. Don't overthink or search for problems where there are none :-)
