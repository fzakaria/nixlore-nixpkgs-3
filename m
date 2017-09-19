From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Tue, 19 Sep 2017 06:27:58 +0000
Message-ID: <29295.r63559660@nixpkgs.nixlore.dev>
In-Reply-To: <29295@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#pullrequestreview-63559660
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Make manageGitoliteRc default to false (option default can be changed in next release, but for now be gentle). Update  text that is affected by that change. Adding release note entry is optional if doing it this way, since there is no breaking change.

UPDATE: Oops, I meant "Make manageGitoliteRc default to FALSE" obviously.
