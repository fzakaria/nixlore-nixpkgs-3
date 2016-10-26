From: "ajrouvoet" <ajrouvoet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab cache directory
Date: Wed, 26 Oct 2016 09:43:18 +0000
Message-ID: <19828.c256299049@nixpkgs.nixlore.dev>
In-Reply-To: <19828@nixpkgs.nixlore.dev>
References: <19828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19828#issuecomment-256299049
X-GitHub-Login: ajrouvoet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Maybe the gitlab package should run something like `gitlab-rake assets:precompile --trace` as part of the build steps?~~

It already does
