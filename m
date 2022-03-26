From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document experimental bcachefs usage
Date: Sat, 26 Mar 2022 05:52:46 +0000
Message-ID: <84725.c1079613842@nixpkgs.nixlore.dev>
In-Reply-To: <84725@nixpkgs.nixlore.dev>
References: <84725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84725#issuecomment-1079613842
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel we do need some documentation about this, at least until it's mainlined.
It's not exactly hard to generate an iso with ``boot.supportedFilesystems = [ "bcachefs" ];``, but that at least needs to be documented.
