From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: fix kernel config options
Date: Fri, 29 May 2020 13:31:12 +0000
Message-ID: <88946.c635973889@nixpkgs.nixlore.dev>
In-Reply-To: <88946@nixpkgs.nixlore.dev>
References: <88946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88946#issuecomment-635973889
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or if possible, in addition to removing `mergeAnswer`, we should somehow make the config options defined in nixpkgs to have a lower priority by default than what the user passes in as their personalized kernel config, so that the user doesn't even have to use `mkForce` to make sure their options override the ones defined in nixpkgs.
