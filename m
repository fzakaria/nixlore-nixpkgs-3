From: "MeRayORG" <MeRayORG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setAttrByPath should take a set as an argument
Date: Tue, 17 Dec 2024 18:35:18 +0000
Message-ID: <58133.c2549294981@nixpkgs.nixlore.dev>
In-Reply-To: <58133@nixpkgs.nixlore.dev>
References: <58133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58133#issuecomment-2549294981
X-GitHub-Login: MeRayORG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is important to me, as I am trying to dynamically add options (to the options set)
Eg. generatedList = [ services mailcow]
setAttrByPath options (generatedList ++[enable]) (mkEnOpt ...)
Would result in an automatic enableoption for my mailcow service.
