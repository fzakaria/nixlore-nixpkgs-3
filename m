From: "joncfoo" <joncfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 1.1.383 -> 1.1.414
Date: Thu, 18 Jan 2018 17:05:04 +0000
Message-ID: <33901.c358713005@nixpkgs.nixlore.dev>
In-Reply-To: <33901@nixpkgs.nixlore.dev>
References: <33901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33901#issuecomment-358713005
X-GitHub-Login: joncfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sifmelcara thanks for looking into this - I did have rsconnect installed locally as you mentioned.

btw I used `propagatedBuildInputs` as mentioned in #33702 and got rstudio working.  I added the line `propagatedBuildInputs = [ qtbase qtwebkit qtwebchannel ];`
