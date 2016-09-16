From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could `services.xserver.xkboptions` be a list not a string?
Date: Fri, 16 Sep 2016 15:19:31 +0000
Message-ID: <18646.c247628392@nixpkgs.nixlore.dev>
In-Reply-To: <18646@nixpkgs.nixlore.dev>
References: <18646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18646#issuecomment-247628392
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chris-martin well I mean with a list/object, the module system will transparently combine definitions in different modules, whereas with concatStringSep, one needs to route the data oneself.

Good idea going further. I like the second one as a compromise between structure and brevity.
