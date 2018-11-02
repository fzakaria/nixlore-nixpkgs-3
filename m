From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] granite: 5.1.0 -> 5.2.0
Date: Fri, 02 Nov 2018 17:29:02 +0000
Message-ID: <49648.c435452543@nixpkgs.nixlore.dev>
In-Reply-To: <49648@nixpkgs.nixlore.dev>
References: <49648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49648#issuecomment-435452543
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can ignore the `transporter` build failure due to `magic-wormhole` not building. autobahn needs a newer txaio. They've been updated in staging - https://github.com/NixOS/nixpkgs/pull/48626#issuecomment-433706880
