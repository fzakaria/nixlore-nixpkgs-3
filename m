From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: add plugins
Date: Wed, 15 Oct 2014 16:16:38 +0000
Message-ID: <4499.c59232289@nixpkgs.nixlore.dev>
In-Reply-To: <4499@nixpkgs.nixlore.dev>
References: <4499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4499#issuecomment-59232289
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga: I mean that doing clean-up to existing plugins and adding new plugins are two logically separate changes; it would be natural to have one "cleanup" commit and one "add plugins" commit. Combining those two changes in a single commit named "add plugins" is wrong/bad, IMHO.
