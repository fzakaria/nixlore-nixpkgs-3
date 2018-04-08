From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: isArm -> isAarch32
Date: Sun, 08 Apr 2018 01:14:39 +0000
Message-ID: <37401.c379510922@nixpkgs.nixlore.dev>
In-Reply-To: <37401@nixpkgs.nixlore.dev>
References: <37401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37401#issuecomment-379510922
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg Well all of https://github.com/NixOS/nixpkgs/projects/8 certainly broke the old cross derivations. But they were already broken anyways, and there is also native ARM builds, so perhaps that was not the best example. That's OK because as I said we can do the deprecation cycle.
