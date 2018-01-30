From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tensorflow: revert to wheel-based build and update to 1.5.0
Date: Tue, 30 Jan 2018 13:05:40 +0000
Message-ID: <34418.c361587460@nixpkgs.nixlore.dev>
In-Reply-To: <34418@nixpkgs.nixlore.dev>
References: <34418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34418#issuecomment-361587460
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Because I do not understand the bazel-based build. @abbradar constructed it but he has been unresponsive for a couple of months. Furthermore, it looks like bazel itself is in a bad state (the derivation has patches which are not even applied). I spent a day trying to fix it without success.
