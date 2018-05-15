From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: web-ext does not work
Date: Tue, 15 May 2018 20:56:58 +0000
Message-ID: <40271.c389310806@nixpkgs.nixlore.dev>
In-Reply-To: <40271@nixpkgs.nixlore.dev>
References: <40271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40271#issuecomment-389310806
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an old version of ```ansi-styles``` is somehow pulled in. We probably need to just add web-ext to nodePackages_8_x.
