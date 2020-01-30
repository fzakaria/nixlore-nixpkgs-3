From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rake: associated Gem is not exposed
Date: Thu, 30 Jan 2020 22:05:36 +0000
Message-ID: <78900.c580483530@nixpkgs.nixlore.dev>
In-Reply-To: <78900@nixpkgs.nixlore.dev>
References: <78900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78900#issuecomment-580483530
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, the gemspec is requiring `rake`, so to be able to generate `Gemfile.lock` and `gemset.nix`, I need to have both a ruby with rake as a gem and ability to execute `bundle` and `bundix`.
