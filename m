From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl: it's vulnerable
Date: Wed, 02 Mar 2016 17:44:11 +0000
Message-ID: <13506.c191345234@nixpkgs.nixlore.dev>
In-Reply-To: <13506@nixpkgs.nixlore.dev>
References: <13506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13506#issuecomment-191345234
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I didn't notice e0d17fdf105. That would be another rebuild of openssl-depending stuff on 16.03.

BTW, I don't understand the reason for the current state of Hydra jobsets. Staging builds with these security patches seems to have been [cancelled](http://hydra.nixos.org/eval/1238922) and "trunk" without the patches [is building](http://hydra.nixos.org/jobset/nixpkgs/trunk). Perhaps there's some intention that I didn't notice?
