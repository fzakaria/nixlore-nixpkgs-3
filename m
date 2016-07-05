From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: doesn't update when modifying rev
Date: Tue, 05 Jul 2016 08:45:38 +0000
Message-ID: <16645.c230420898@nixpkgs.nixlore.dev>
In-Reply-To: <16645@nixpkgs.nixlore.dev>
References: <16645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16645#issuecomment-230420898
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok thanks!
User-friendliness isn't really the problem, but it's definitely error-prone, because updating the `rev` (in my case) didn't cause nix to re-checkout the repository.
But why should `fetchFromGitHub` have a different behaviour? And how do you get `fetchFromGitHub` behaviour from, say, bitbucket?
