From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Sun, 05 Jun 2016 07:09:16 +0000
Message-ID: <9250.c223797077@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-223797077
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another non-obvious point is that nixup operations aren't atomic in the way that nixos operations are, because you have to modify multiple files in $HOME - you can't do it as switching a single root symlink, unless maybe if nixup took ownership of the whole $HOME directory
