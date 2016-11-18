From: "dckc" <dckc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to subscribe to security advisory notices for nixpkgs / nixos?
Date: Fri, 18 Nov 2016 23:39:26 +0000
Message-ID: <13515.c261670551@nixpkgs.nixlore.dev>
In-Reply-To: <13515@nixpkgs.nixlore.dev>
References: <13515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13515#issuecomment-261670551
X-GitHub-Login: dckc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is excellent progress. Thanks for the update - I couldn't see the forest for the trees without it.

I'd be quite happy for you to declare victory, at least to a certain extent, based on the existing process. Actually, I see monitor.nixos.org is on the nixpkgs page and two hops from the NixOS support page via the nixpkgs manual (though I can't actually reach the monitor page just now).

I see answers to several of my questions:
-  [x] what is the security update policy and process?
  - nixpkgs tracks other distros via https://lwn.net/Vulnerabilities/
  - security fixes are back-ported to the stable 16.09 release
    - [ ] Does 16.09 continue to get back-ported security updates after the 17.03 release?
- [x] how to subscribe to package update notices?
  - use the hydra channels:
    - https://hydra.nixos.org/job/nixos/release-16.09/tested
    - https://hydra.nixos.org/job/nixos/trunk-combined/tested
- [ ] How can I tell if a given set of packages is vulnerable?
  - try monitor.nixos.org, though it's early days
- [x] what is the next step in developing a process?
  - Vulnerability Roundup 10, where roundup 9 was #20462 and so on
- [x] who has the ball?
  - @grahamc along with the participants of roundup 9 #20462
    - [ ] the Assignees of this ticket are a little misleading. Delete? update?
- [x] Who has mandate to decide what the process is?
  - following the principle of "they who do the work make the rules", the folks who participate in the weekly vulnerability review
