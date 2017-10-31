From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-oracle: init at 1.1.1
Date: Tue, 31 Oct 2017 15:31:32 +0000
Message-ID: <31036.c340800304@nixpkgs.nixlore.dev>
In-Reply-To: <31036@nixpkgs.nixlore.dev>
References: <31036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31036#issuecomment-340800304
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ahstro Be aware, that elm-oracle should be packaged under `elmPackages` and not `nodePackages`. I did the same mistake in #30320.
