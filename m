From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] docker, dockerTools: Unpin Go 1.9 (remove Go from Docker closure)
Date: Mon, 04 Jun 2018 12:57:52 +0000
Message-ID: <41435.c394345278@nixpkgs.nixlore.dev>
In-Reply-To: <41435@nixpkgs.nixlore.dev>
References: <41435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41435#issuecomment-394345278
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the main question is: how to manage package version override, so that `removeReferencesTo` works?

Maybe the real question is formulated backwards. It is a quirk, and we need to change `removeReferencesTo` itself, to work with normal overrides.
