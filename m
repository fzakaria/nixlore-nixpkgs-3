From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Mon, 06 Oct 2014 09:42:49 +0000
Message-ID: <3594.c57994742@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-57994742
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I wrote a small script to graph the evolution of the evaluation time, but I discovered it was constant. I tried on another computer (one with a SSD), and I have found a difference between master and 14.04.

Can you confirm that you have a SSD and that the evaluation is IO-bound otherwise? 

Anyway, I'll use my script on my SSD-computer and show you the results.
