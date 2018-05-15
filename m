From: "AdrianVovk" <AdrianVovk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DMD or related packages are broken on NixOS 18.09
Date: Tue, 15 May 2018 00:59:43 +0000
Message-ID: <40461.c389008865@nixpkgs.nixlore.dev>
In-Reply-To: <40461@nixpkgs.nixlore.dev>
References: <40461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40461#issuecomment-389008865
X-GitHub-Login: AdrianVovk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This renders my system virtually unusable, since not having my terminal completely ruined my workflow. I'm rolling back my Nix installation, but I will need the configuration changes I applied. Please fix this. I do not understand why it is building in the first place. Isn't the cache supposed to handle that? Also, how did a broken package make it into nixpkgs. Doesn't hydra check for that?

I appologise for my rant. It's just frustrating that I cannot have both my workflow and the changes necessary to build my projects (allowing me to change brightness without sudo) at once. Isn't NixOS supposed to alleviate these things? I understand that I am using the unstable branch, but, as I understood, that does not invalidate any of the protections set into place to stop broken packages from shipping. Am I missing something here? Is this somehow related to #40456?
