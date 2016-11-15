From: "fmthoma" <fmthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3 module: refactor
Date: Tue, 15 Nov 2016 07:07:22 +0000
Message-ID: <20385.c260564134@nixpkgs.nixlore.dev>
In-Reply-To: <20385@nixpkgs.nixlore.dev>
References: <20385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20385#issuecomment-260564134
X-GitHub-Login: fmthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes Although this change simplifies the code a bit, it does not simplify things from a user perspective. The original intention for having a dedicated `i3-gaps` window manager was for people who know the fork by its name to be able to use it in NixOS without any additional documentation required. With your change, however, this is not true any longer. See also the original pull request introducing `i3-gaps` (#15917) where we had a similar discussion.

Is there any possibility to have your refactoring without changing the user interface?
