From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pass: broken in Darwin
Date: Sat, 24 Sep 2016 21:26:26 +0000
Message-ID: <18929.c249388571@nixpkgs.nixlore.dev>
In-Reply-To: <18929@nixpkgs.nixlore.dev>
References: <18929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18929#issuecomment-249388571
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you remove "procps" from the build inputs it will build. procps should be linux-only.
