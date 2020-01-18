From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sat, 18 Jan 2020 16:12:46 +0000
Message-ID: <77578.c575913362@nixpkgs.nixlore.dev>
In-Reply-To: <77578@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#issuecomment-575913362
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested migration on an existing NixOS which uses this module and it worked very smoothly. I was presented with a clear message indicating I had to specify an e-mail address in my configuration and exactly how to do so :+1: 

Has anyone else tested this yet? Aside from my optional request to make `credentialsFile` a `types.path` instead of `types.str` I think this is ready for review.
