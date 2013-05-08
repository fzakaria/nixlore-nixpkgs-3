From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-versions-in-one-file
Date: Wed, 08 May 2013 13:29:36 +0000
Message-ID: <310.c17605401@nixpkgs.nixlore.dev>
In-Reply-To: <310@nixpkgs.nixlore.dev>
References: <310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310#issuecomment-17605401
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an experiment whether we get an improvement in workflow or not. I don't understand how it can be done in a branch. Also it seems rather easy to get rid of the derivation written in this style: on the next version bump, you copy the common portion, append a version-specific portion and replace versionedDerivation with mkDerivation.
