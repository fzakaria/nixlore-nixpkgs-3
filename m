From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have official policy for deprecating packages
Date: Tue, 31 May 2016 17:32:12 +0000
Message-ID: <15357.c222761210@nixpkgs.nixlore.dev>
In-Reply-To: <15357@nixpkgs.nixlore.dev>
References: <15357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15357#issuecomment-222761210
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be fine to print the deprecated dependencies regardless when building a package. I agree that deprecations deadlines should be for one or more NixOS releases. I also want to add that NixOS declares deprecations in a file, so having deprecated-packages.nix would be familiar and possibly easier to maintain. Just git blame and remove the lines older than release x, or a fixed time if it will be decided that the deadline is fixed for example 1 year.
