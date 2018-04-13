From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-openid: init at 2.2.5
Date: Fri, 13 Apr 2018 15:41:35 +0000
Message-ID: <38788.c381176086@nixpkgs.nixlore.dev>
In-Reply-To: <38788@nixpkgs.nixlore.dev>
References: <38788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38788#issuecomment-381176086
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But it's generally a bad idea to use security-related software that hasn't been updated in 4 years

Thats true, but imo not in the control of a package manager. I am packaging this because `sagenb` (jupyter notebook) depends on `flask-openid` which depends on this. In the case of a jupyter notebook, the bad security might be acceptable. But in any case, wheather or not to use this is the decision of the upstream developers (`sagenb` in this case).
