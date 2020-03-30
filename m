From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.alarmdecoder: init at v1.13.9
Date: Mon, 30 Mar 2020 21:58:45 +0000
Message-ID: <83583.c606273423@nixpkgs.nixlore.dev>
In-Reply-To: <83583@nixpkgs.nixlore.dev>
References: <83583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83583#issuecomment-606273423
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm actually a bit confused. It seems like alarmdecoder doesn't build with Python 3.5 since pytfdi isn't supported for Python 3.5. Should I then make alarmdecoder `disabled = pythonOlder "3.6"`? But it seems like the library works with python2?

Someone probably froze it for python2, and the python3 release doesn't support python3.5
