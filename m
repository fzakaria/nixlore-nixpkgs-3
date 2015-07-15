From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml modules needed for XAPI (XenServer)
Date: Wed, 15 Jul 2015 10:08:40 +0000
Message-ID: <8672.c121565160@nixpkgs.nixlore.dev>
In-Reply-To: <8672@nixpkgs.nixlore.dev>
References: <8672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8672#issuecomment-121565160
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl, thank your very much for efforts of reviewing the new packages! I went through the list again and removed packages that are already in nixpkgs. I also tried to apply changes according to your comments.

Concerning the change from fetchurl to fetchFromGithub, is there a tool to do the conversion automatically, because there seem to be a lot of packages throughout nixpkgs that are affected?

Also, would you be fine with the changes in #8705 ?
