From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Fri, 09 Oct 2020 10:10:16 +0000
Message-ID: <79877.c706094580@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-706094580
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we name it `_internalLevenshtein` or even require the user to call it as `_internalLevenshtein {__acceptThisFunctionIsInternalAndCanBeRemovedAtAnyTime = true; } a b` to rid us of such support requirements?
