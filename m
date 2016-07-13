From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos copySystemConfiguration: enable by default
Date: Wed, 13 Jul 2016 14:50:49 +0000
Message-ID: <16922.c232379757@nixpkgs.nixlore.dev>
In-Reply-To: <16922@nixpkgs.nixlore.dev>
References: <16922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16922#issuecomment-232379757
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your PR message contains useful information about why we should have this. IMHO, that belongs in the commit message as well. (Btw, if the commit started out with that message, github would automatically copy it to the PR message when you open the PR.)

How does it work for users with modularized configuration.nix? Does only the configuration.nix file itself get copied, or also all referenced files?
