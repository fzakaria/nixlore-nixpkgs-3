From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spamassassin: sa-learn command does not work
Date: Fri, 15 Sep 2017 14:09:05 +0000
Message-ID: <29414.c329793423@nixpkgs.nixlore.dev>
In-Reply-To: <29414@nixpkgs.nixlore.dev>
References: <29414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29414#issuecomment-329793423
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti 
that observation is correct. we should patch sa-learn to use site-configpath also as i did for the other command. i would want that as well, shall i take a look?
