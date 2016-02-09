From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simple change to `mkDerivation` to make it hard to accidentally get a huge closure
Date: Tue, 09 Feb 2016 21:50:14 +0000
Message-ID: <12898.c182092982@nixpkgs.nixlore.dev>
In-Reply-To: <12898@nixpkgs.nixlore.dev>
References: <12898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12898#issuecomment-182092982
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which platforms don't split them, and why does that affect this? I don't see any other way to impose a hard "you don't want this" limit today. The basic wisdom I want to encode is that I think we all have a reasonable expectation that most packages shouldn't depend on their compiler. It wouldn't be very hard to tell the computer about that.
