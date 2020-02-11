From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: helpful 'fetchFromGithub' typo message
Date: Tue, 11 Feb 2020 19:11:47 +0000
Message-ID: <79854.c584801945@nixpkgs.nixlore.dev>
In-Reply-To: <79854@nixpkgs.nixlore.dev>
References: <79854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79854#issuecomment-584801945
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 In nixpkgs, the `callPackage` function can detect missing arguments and search for similar ones in that case. Seems to work, currently working on similarity search :)
