From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fromXML builtin?
Date: Sun, 10 Mar 2019 13:49:00 +0000
Message-ID: <57239.c471307830@nixpkgs.nixlore.dev>
In-Reply-To: <57239@nixpkgs.nixlore.dev>
References: <57239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57239#issuecomment-471307830
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Importing from a derivation is... at least a non-standard thing ATM that we don't commonly allow in the NixPkgs repo.  I don't really know any details about it.  The main fundamental problem is that you need to "build"  (or at least download) already during evaluation, which is quite disruptive.
