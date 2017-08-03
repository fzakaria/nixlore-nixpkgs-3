From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages broken in master
Date: Thu, 03 Aug 2017 20:19:40 +0000
Message-ID: <27873.c320078847@nixpkgs.nixlore.dev>
In-Reply-To: <27873@nixpkgs.nixlore.dev>
References: <27873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27873#issuecomment-320078847
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah https://github.com/NixOS/nixpkgs/commit/8d76effc178747f0c8f456fe619c1b014736a6af#diff-a070e31e9cecdb4638e536bb958ca1dfR89 was in error; It  should be `-z`. But this was also fixed on master.
