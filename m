From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] add sepaxml & fints
Date: Tue, 18 Dec 2018 14:27:14 +0000
Message-ID: <52486.r186093329@nixpkgs.nixlore.dev>
In-Reply-To: <52486@nixpkgs.nixlore.dev>
References: <52486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52486#pullrequestreview-186093329
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Aren't these packages python3-only? In that case, please add `disabled = !isPy3k`.
