From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CODEOWNERS file for review requests
Date: Wed, 19 Jul 2017 15:59:04 +0000
Message-ID: <27499.c316433625@nixpkgs.nixlore.dev>
In-Reply-To: <27499@nixpkgs.nixlore.dev>
References: <27499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27499#issuecomment-316433625
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth Regarding vulnerability roundups, the software tools @grahamc developed don't work reliably anymore. For instance, LWN discontinued its vulnerability database which we were using. We are currently looking at new tools like vulnix but that doesn't work on a nixpkgs checkout yet. The security team is nonetheless monitoring the relevant channels to deliver security updates in a timely manner.
