From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Refactor uWSGI
Date: Sun, 28 Feb 2016 01:36:21 +0000
Message-ID: <13125.c189761116@nixpkgs.nixlore.dev>
In-Reply-To: <13125@nixpkgs.nixlore.dev>
References: <13125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13125#issuecomment-189761116
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar sorry for the late reply, i tested the new module and everything i used in my configuration is working.
btw. i tried to solve the same issue with implicity python dependencies in PR #13524 and `python.buildEnv` worked very well in my case. Maybe this is an alternative instead of manually stitching together the pythonPath for the json output.

Keep up your good work!
