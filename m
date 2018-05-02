From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: Fix darwin build
Date: Wed, 02 May 2018 20:32:02 +0000
Message-ID: <39879.c386111264@nixpkgs.nixlore.dev>
In-Reply-To: <39879@nixpkgs.nixlore.dev>
References: <39879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39879#issuecomment-386111264
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my mistake- libiconv should add the flag on its own. See ee08469d6cf45eaa9d592c097f154cd225fdb982.
