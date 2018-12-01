From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgcli: 2.0.0 -> 2.0.1
Date: Sat, 01 Dec 2018 21:42:21 +0000
Message-ID: <51269.c443460743@nixpkgs.nixlore.dev>
In-Reply-To: <51269@nixpkgs.nixlore.dev>
References: <51269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51269#issuecomment-443460743
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace looks like there was an issue due to nixpkgs still being python2 by default, I have python3 by default and had no issues. Pushed a commit to pin to Python 3 which I've tested locally.
