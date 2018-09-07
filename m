From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ncclient: refactor + init pythonPackages.selectors2
Date: Fri, 07 Sep 2018 13:45:04 +0000
Message-ID: <46186.c419443969@nixpkgs.nixlore.dev>
In-Reply-To: <46186@nixpkgs.nixlore.dev>
References: <46186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46186#issuecomment-419443969
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this could be fixed with a `sed` replacement. It is a variable that is set within the python code itself. https://github.com/SethMichaelLarson/selectors2/blob/master/tests/support.py#L16 

I don't think that it is changeable via the command line. Do you think it is appropriate to use a `sed` replacement for a patch on the test?
