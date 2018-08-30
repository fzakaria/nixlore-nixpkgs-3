From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: get-version-suffix script returns bad version given current tag structure
Date: Thu, 30 Aug 2018 14:28:02 +0000
Message-ID: <27226.c417339470@nixpkgs.nixlore.dev>
In-Reply-To: <27226@nixpkgs.nixlore.dev>
References: <27226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27226#issuecomment-417339470
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry my thing was unclear, but I'm talking about the actual state of the repository. The script assumes a certain tag structure in the repo and unless we follow it, will not show the right thing. I think it's now in a reasonable state though, since `git describe` returns `18.03-beta-19861-gda11a260088`.

Not sure if it can be made more robust, but I'm not opposed to closing this now.
