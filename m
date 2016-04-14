From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add gnome shell extensions
Date: Thu, 14 Apr 2016 09:50:08 +0000
Message-ID: <14679.c209855876@nixpkgs.nixlore.dev>
In-Reply-To: <14679@nixpkgs.nixlore.dev>
References: <14679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14679#issuecomment-209855876
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @aneeshusa,

I agree that we should keep these out of gnome3.x specific directory - most of them work fine on most shell versions.

I don't know about top-level/all-pacakges. Maybe put them all under a `gnome3.shellExtensions` object?

And yep, feel free to add me as an additional maintainer for `impatience`.
