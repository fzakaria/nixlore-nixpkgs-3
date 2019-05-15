From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Depend on curl.dev to provide `curl-config`.
Date: Wed, 15 May 2019 00:12:13 +0000
Message-ID: <61527.r237559051@nixpkgs.nixlore.dev>
In-Reply-To: <61527@nixpkgs.nixlore.dev>
References: <61527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61527#pullrequestreview-237559051
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a —with-curl option for git? I think that would be better. Otherwise you wind up linking to the nonstatic curl I think
