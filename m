From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam not starting [steam not found] (18.03)
Date: Thu, 06 Sep 2018 05:46:03 +0000
Message-ID: <42114.c418971856@nixpkgs.nixlore.dev>
In-Reply-To: <42114@nixpkgs.nixlore.dev>
References: <42114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42114#issuecomment-418971856
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem was existing `/lib` directory as described in #37187.
