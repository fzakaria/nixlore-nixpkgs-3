From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: take buildInputs
Date: Wed, 22 Aug 2018 12:25:00 +0000
Message-ID: <45435.r148456035@nixpkgs.nixlore.dev>
In-Reply-To: <45435@nixpkgs.nixlore.dev>
References: <45435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45435#pullrequestreview-148456035
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes sense. Can you also add `nativeBuildInputs` and `propagatedBuildInputs` and `propagatedNativeBuildInputs`?
