From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "http-parser: Broken on Pure Darwin"
Date: Tue, 09 Aug 2016 12:11:32 +0000
Message-ID: <17609.c238534129@nixpkgs.nixlore.dev>
In-Reply-To: <17609@nixpkgs.nixlore.dev>
References: <17609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17609#issuecomment-238534129
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I guess that has to be done in case someone doesn't know how to fix the build to be pure. (Or maybe @copumpkin would know a third way to solve this). Though I think on top on that you should add `hydraPlatforms = [];` to keep the broken jobs away from Hydra.
