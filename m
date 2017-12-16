From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: allow user to disable tooltips
Date: Sat, 16 Dec 2017 18:31:42 +0000
Message-ID: <32741.c352201757@nixpkgs.nixlore.dev>
In-Reply-To: <32741@nixpkgs.nixlore.dev>
References: <32741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32741#issuecomment-352201757
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems unfair to deny the developer the chance to display their popup at least once to the new users, especially the donation popup. In general I have nothing against apps that display one popup on each startup (which was typical of shareware apps), and I would not want to disable this popup by default even if upstream admitted that they want to display it to every user on every startup. The two options I see are (1) disable the popup with a comment "enable with the update to 0.5.14 to reevaluate" or "enable when upstream closes issue number X", or (2) provide the version without popup under a different attribute, e.g. `rambox-nopopup` and a comment with an explanation or a link to this PR.
