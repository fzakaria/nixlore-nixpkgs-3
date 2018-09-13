From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.0.52 -> 2.1.4
Date: Thu, 13 Sep 2018 10:09:34 +0000
Message-ID: <46599.c420955307@nixpkgs.nixlore.dev>
In-Reply-To: <46599@nixpkgs.nixlore.dev>
References: <46599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46599#issuecomment-420955307
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that this will not work with versions of qt that aren't 5.9, which
currently does not build on NixOS.

qtwebkit now builds successfully due to this https://github.com/NixOS/nixpkgs/commit/cb380983ed941e5e40fa7423c26f363636a42233 commit.
