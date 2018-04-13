From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-openid: init at 2.2.5
Date: Fri, 13 Apr 2018 07:44:49 +0000
Message-ID: <38788.r111911935@nixpkgs.nixlore.dev>
In-Reply-To: <38788@nixpkgs.nixlore.dev>
References: <38788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38788#pullrequestreview-111911935
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be disabled for Python 3: https://github.com/openid/python-openid#requirements

I'm against packaging this. See https://github.com/openid/python-openid/issues/66 and https://github.com/openid/python-openid/issues/67. Since the last commit is from 2014, it doesn't seem like this will be fixed at all. It should at least be marked as insecure.
