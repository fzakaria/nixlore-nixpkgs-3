From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fetchdir
Date: Thu, 15 Sep 2016 00:44:48 +0000
Message-ID: <18613.c247200749@nixpkgs.nixlore.dev>
In-Reply-To: <18613@nixpkgs.nixlore.dev>
References: <18613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18613#issuecomment-247200749
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can definitely see your pain here, and can sympathize. :(

Even more, (IMHO) it should only be used if the directory won't change at all, and a _new_ directory will be made with the new release. This fetcher almost guarantees out of date nixpkg repositories will have a broken definition.

(clarifying, based on conversation in #nixos:) I'm not against this fetcher, but it is notably brittle.
