From: "aroben" <aroben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Github does not highlight Nix anymore
Date: Mon, 01 Dec 2014 13:18:10 +0000
Message-ID: <5109.c65063037@nixpkgs.nixlore.dev>
In-Reply-To: <5109@nixpkgs.nixlore.dev>
References: <5109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5109#issuecomment-65063037
X-GitHub-Login: aroben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! It might be good to do some quick tests with GitHub's highlighter too at https://lightshow.githubapp.com. It doesn't accept YAML grammars currently; I'll look into adding that.

Once you're satisfied with your grammar, stick it in a GitHub repo with an appropriate license and follow step 2 of https://github.com/github/linguist/blob/master/CONTRIBUTING.md#i-want-to-add-support-for-the-x-programming-language and open a PR. Or ping me and I'll be happy to add it for you.
