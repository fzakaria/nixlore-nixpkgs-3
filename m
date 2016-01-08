From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages: init php56Packages and php70Packages
Date: Fri, 08 Jan 2016 16:32:08 +0000
Message-ID: <12235.c170048457@nixpkgs.nixlore.dev>
In-Reply-To: <12235@nixpkgs.nixlore.dev>
References: <12235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12235#issuecomment-170048457
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you check if the packages build with PHP 7?

Also when you add php56Packages, just set `phpPackages = php56Packages` a few lines above to avoid duplication and make it clearer that they are the same currently.
