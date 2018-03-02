From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix default.nix is garbage collected
Date: Fri, 02 Mar 2018 14:14:19 +0000
Message-ID: <36190.c369931427@nixpkgs.nixlore.dev>
In-Reply-To: <36190@nixpkgs.nixlore.dev>
References: <36190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36190#issuecomment-369931427
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti It would only be a  build-time dependency, and thus only kept if `keep-derivations` and `keep-outputs` are both true. Those settings indicate "I don't want to have to do any work to rebuild things I already have and I'll take the disk hit"
