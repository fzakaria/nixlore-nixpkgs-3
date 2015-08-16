From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make services.smartd much more helpful
Date: Sun, 16 Aug 2015 22:42:21 +0000
Message-ID: <9280.c131636375@nixpkgs.nixlore.dev>
In-Reply-To: <9280@nixpkgs.nixlore.dev>
References: <9280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9280#issuecomment-131636375
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga I changed one of them to `mkEnableOption`, others won't do because they have nontrivial defaults.
