From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.importlib-metadata: 1.3.0 -> 1.5.0
Date: Sun, 23 Feb 2020 22:32:52 +0000
Message-ID: <80893.c590124300@nixpkgs.nixlore.dev>
In-Reply-To: <80893@nixpkgs.nixlore.dev>
References: <80893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80893#issuecomment-590124300
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jonringer. Thanks for looking. As for your suggestion - that's what I did at first, and it yielded the infinite recursion error that I posted. If you look at my two commits, you'll see one added the pyfakefs checkDep and then my workaround removed it again since it caused the inf recur error.

Obviously deleting the test is not ideal, but I don't know how to proceed with your recommendation without hitting the recursion error.
