From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-o: 1.17.3 -> 1.18.0
Date: Fri, 24 Apr 2020 07:33:58 +0000
Message-ID: <85869.c618854341@nixpkgs.nixlore.dev>
In-Reply-To: <85869@nixpkgs.nixlore.dev>
References: <85869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85869#issuecomment-618854341
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for all of your hints! I picked in the changes of  #85682, using now `buildGoModule` and switched to the standard go version as well.

@GrahamcOfBorg eval

The configuration in the module has to be changed as well, but I'd like to do that in another PR.
