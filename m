From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation doesn't propagate passthru which was added by `extendDerivation`
Date: Fri, 07 Sep 2018 23:42:03 +0000
Message-ID: <45933.c419593472@nixpkgs.nixlore.dev>
In-Reply-To: <45933@nixpkgs.nixlore.dev>
References: <45933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45933#issuecomment-419593472
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any harm in also adding `passthru` as a native derivation attribute? It seems like it would make this work, and wouldn't affect the derivation's hash, just like any other passthru attribute. Do we _want_ this to be unsupported, or do we just happen to not support it at the moment?
