From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedgnuplot: init at 1.49
Date: Thu, 28 Jun 2018 04:02:41 +0000
Message-ID: <42668.c400904007@nixpkgs.nixlore.dev>
In-Reply-To: <42668@nixpkgs.nixlore.dev>
References: <42668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42668#issuecomment-400904007
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to run the plot tests but they fail because they check if rendered outputs are precisely equal to those expected using gnuplot 4.6.4. gnuplot 5's rendering slightly changed. That's why the tests are skipped.
Should I disable tests even if they are skipped in upstream?

> Does feedgnuplot support the current nixpkgs version of gnuplot ?

Looking at the homepage and manual, they do not mention about gnuplot's version requirement. Actually it runs fine with gnuplot 5 in my environment.
