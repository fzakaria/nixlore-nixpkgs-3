From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sensu: nixos module - WIP
Date: Fri, 02 Aug 2019 03:56:28 +0000
Message-ID: <28026.c517538390@nixpkgs.nixlore.dev>
In-Reply-To: <28026@nixpkgs.nixlore.dev>
References: <28026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28026#issuecomment-517538390
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are using sensu *extensively* based on this PR (with a lot of custom bits that are not part of this), but as sensu legacy is being phased out in favour of the go version, this will require extensive changes. 

Those changes we will have to do sometime before sensu legacy is retired (end this year).
