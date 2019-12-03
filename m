From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/acme: switch to lego and support DNS challenge
Date: Tue, 03 Dec 2019 02:15:06 +0000
Message-ID: <63613.c560967052@nixpkgs.nixlore.dev>
In-Reply-To: <63613@nixpkgs.nixlore.dev>
References: <63613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63613#issuecomment-560967052
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll be so sad if this functionality isn't added to `20.03` :sob: 

I believe the correct path forward is to replace `security.acme.certs` instead of creating a competing service. I think we should try our hardest to make this module as compatible as possible with the current service options, though not to the detriment of the new service.

If anyone disagrees can they please speak up.

@petabyteboy if there is agreement (or at least no disagreement) with what I have said are you motivated to continue on with this PR as described?
