From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce service: add noDesktop option
Date: Tue, 10 May 2016 15:43:34 +0000
Message-ID: <15024.c218199842@nixpkgs.nixlore.dev>
In-Reply-To: <15024@nixpkgs.nixlore.dev>
References: <15024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15024#issuecomment-218199842
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. It indeed becomes pretty complicated. The `xfconf-query` command also seems to be implemented in terms of a d-bus interface which could bring many complications to using it during builds.

I have no objections against this new `noDesktop`. As you said, it is always nice to be provided with this possibility of building from the empty set. The code seems pretty straightforward.
