From: "logann2019" <logann2019@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam does not run on 18.03 and unstable
Date: Wed, 05 Sep 2018 22:40:04 +0000
Message-ID: <37187.c418904383@nixpkgs.nixlore.dev>
In-Reply-To: <37187@nixpkgs.nixlore.dev>
References: <37187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37187#issuecomment-418904383
X-GitHub-Login: logann2019
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note for the walkers: I had this issue because i had a /lib directory on the root. 
fix: mv /lib to /lib2 ...
