From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesystems: use list of strings for fs options
Date: Mon, 18 Jan 2016 21:29:57 +0000
Message-ID: <10518.c172659078@nixpkgs.nixlore.dev>
In-Reply-To: <10518@nixpkgs.nixlore.dev>
References: <10518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10518#issuecomment-172659078
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased this against the nixos-version I'm currently using (d0e3cca). @offlinehacker, the only changes should be for file system options. Nothing will cause errors until 16.09 (just throw warnings), so if there are any other changes it shouldn't cause breakage and we have a fairly long depreciation period to fix things.

I'd like to get this in before 16.03, if possible!
