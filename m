From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get Nix to be a supported language on travis-ci
Date: Thu, 30 Jun 2016 12:20:00 +0000
Message-ID: <15749.c229641959@nixpkgs.nixlore.dev>
In-Reply-To: <15749@nixpkgs.nixlore.dev>
References: <15749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15749#issuecomment-229641959
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moretea The "container-based" Travis environment are a little bit faster and tend to have less of a backlog and sudo isn't available for those. https://docs.travis-ci.com/user/ci-environment/#Virtualization-environments
