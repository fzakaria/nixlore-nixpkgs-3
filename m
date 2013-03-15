From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wicd failure
Date: Fri, 15 Mar 2013 10:58:54 +0000
Message-ID: <379.c14954766@nixpkgs.nixlore.dev>
In-Reply-To: <379@nixpkgs.nixlore.dev>
References: <379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379#issuecomment-14954766
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adjusting PYTHONPATH in your user environment shouldn't be necessary at all. As far as I know, the only use case for setting PYTHONPATH is if people want to install python modules in nix and have them available to the python interpreter (or perhaps the IPython interpreter). If any package expects PYTHONPATH to be set in the user environment then it's definitely a bug IMO. When I was testing wicd, I believe I had a clean environment, but I will check that.

(Edited: was missing a word)
