From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clementine requires unfree libspotify to build
Date: Wed, 04 Apr 2018 18:33:18 +0000
Message-ID: <38315.c378700875@nixpkgs.nixlore.dev>
In-Reply-To: <38315@nixpkgs.nixlore.dev>
References: <38315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38315#issuecomment-378700875
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh am I missing something?

As mentioned above it seems as the free celementine build requires libspotify, so my suggestion would be to make clementineFree the default and rename clementine to clementineUnfree and then we wouldn’t actually have to mess around with config.allowUnfree conditionals, right? :)
