From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to start kde
Date: Mon, 26 Mar 2018 06:30:15 +0000
Message-ID: <37720.c376059901@nixpkgs.nixlore.dev>
In-Reply-To: <37720@nixpkgs.nixlore.dev>
References: <37720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37720#issuecomment-376059901
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am by no means an expert on Qt but what @vcunat is saying seems like the most probably cause. The easiest way to try this out is to blow away any Qt application that you have installed in your user environment.
