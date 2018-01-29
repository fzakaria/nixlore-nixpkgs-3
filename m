From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Mon, 29 Jan 2018 10:53:50 +0000
Message-ID: <34188.c361209384@nixpkgs.nixlore.dev>
In-Reply-To: <34188@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#issuecomment-361209384
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build home-assistant
@GrahamcOfBorg test home-assistant

@FRidh I believe this is ready for merging.
Remaining ideas like automatically adding dependencies according to the `config` option can be dealt with in further PRs. This way, other people can also contribute.
