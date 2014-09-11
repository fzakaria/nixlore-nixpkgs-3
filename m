From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unset mutableUsers requires a json file?
Date: Thu, 11 Sep 2014 06:30:16 +0000
Message-ID: <4016.c55225262@nixpkgs.nixlore.dev>
In-Reply-To: <4016@nixpkgs.nixlore.dev>
References: <4016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4016#issuecomment-55225262
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you eelco. This did solve all my issues, just finished a successful rebuild on master.

I don't know if it has been stated somewhere earlier already but the require deprecation should probably be repeated in the 14.04 -> 14.10 upgrade instructions since it will now brake configurations such as above.
