From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Haskell GHC 8.0.1-rc4 configuration updates
Date: Tue, 03 May 2016 08:00:44 +0000
Message-ID: <15167.c216462812@nixpkgs.nixlore.dev>
In-Reply-To: <15167@nixpkgs.nixlore.dev>
References: <15167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15167#issuecomment-216462812
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a little concerned about all those overrides that pin our package version to a specific Git version. Who is going to remove that override after the update has been released? This would a lot easier if we had upstream tickets to follow, at least, but as it is this feels like a maintenance nightmare, especially considering the total lack of documentation for any of those changes, i.e. I have no clue _why_ those overrides are necessary in the first place.
