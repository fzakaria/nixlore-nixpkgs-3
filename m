From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some GHC dependencies on iOS
Date: Wed, 16 May 2018 18:14:24 +0000
Message-ID: <40393.c389615296@nixpkgs.nixlore.dev>
In-Reply-To: <40393@nixpkgs.nixlore.dev>
References: <40393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40393#issuecomment-389615296
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco see 62fd669ab709fbe1b1a7a7a9220c6a42a1c57acd on staging, it should be `targetPrefix` now. That's the last thing

Overall, I wanted to start with the framework depends (outside `env`) because that is unambiguously a good thing, whereas these most of these are our grosser hacks I'm fine not upstreaming until the last second.
