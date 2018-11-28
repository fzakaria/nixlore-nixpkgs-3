From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modularity: Document the ability to use non-files in imports
Date: Wed, 28 Nov 2018 13:39:09 +0000
Message-ID: <50503.c442449667@nixpkgs.nixlore.dev>
In-Reply-To: <50503@nixpkgs.nixlore.dev>
References: <50503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50503#issuecomment-442449667
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it was designed to also accept configuration sets and not just paths. That should be documented and not just be a hidden feature? I can see your point that it makes things harder to debug but should that not be the users choice in the end? 
I personally find that feature quite useful for defining nixops deployments, where machines share some configurations but not so much that I would want to put in a separate file.
