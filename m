From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages: are (mostly) broken
Date: Thu, 25 Dec 2014 12:35:17 +0000
Message-ID: <5450.c68101999@nixpkgs.nixlore.dev>
In-Reply-To: <5450@nixpkgs.nixlore.dev>
References: <5450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5450#issuecomment-68101999
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svanderburg What's the benefit behind this smart version detection for recursive dependencies? As far as i understand it should not matter if only exact versions are matched, then it's up to npm to choose what he wants and from nix point of view it works.
