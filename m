From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtlocation: enable parallel building
Date: Tue, 29 May 2018 13:50:35 +0000
Message-ID: <41205.c392783862@nixpkgs.nixlore.dev>
In-Reply-To: <41205@nixpkgs.nixlore.dev>
References: <41205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41205#issuecomment-392783862
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, this was inadvertently merged with #41206 in 50c82704a8b0c412adc633c95672f863b6c05281; but I hope there is no reason to temporarily revert it. (Hydra has not yet built qtlocation on the previous master, but some of the packages that depend on mysql also depend on qtlocation, so I have been testing these changes together.)
