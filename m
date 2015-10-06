From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS LTS package sets
Date: Tue, 06 Oct 2015 21:16:26 +0000
Message-ID: <10215.c146004236@nixpkgs.nixlore.dev>
In-Reply-To: <10215@nixpkgs.nixlore.dev>
References: <10215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10215#issuecomment-146004236
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti That seems like a much cleaner way to do things. It does carry one downside, however - I don't see a way to provide a warning/error to users who try to supply their own version of one of the built-in packages. This then results in the package choice being silently ignored, which would be confusing, as @ryantrinkle points out.
