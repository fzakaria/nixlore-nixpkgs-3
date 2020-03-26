From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysemy-plugin: fix build
Date: Thu, 26 Mar 2020 09:25:01 +0000
Message-ID: <83294.c604320493@nixpkgs.nixlore.dev>
In-Reply-To: <83294@nixpkgs.nixlore.dev>
References: <83294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83294#issuecomment-604320493
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback!

As per this discussion on Discourse, I'm initially including the patch to include the required version of ghc-tcplugins-extra, in the hope that `hackage-packages.nix` will be automatically updated tomorrow. I'll then do the second part of actually getting `polysemy-plugin` to use that version.
