From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add `*Platform.is*` predicates and alias `stdenv.is*` to `hostPlatform`'s
Date: Mon, 22 May 2017 03:43:48 +0000
Message-ID: <25976.c302992346@nixpkgs.nixlore.dev>
In-Reply-To: <25976@nixpkgs.nixlore.dev>
References: <25976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25976#issuecomment-302992346
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I believe you mean build and host platforms. If they both need to be darwin--in your example is it because impurities?---then requiring `buildPlatform.isDarwin && hostPlatform.isDarwin` is IMO worthwhile for the clarity ,
