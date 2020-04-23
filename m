From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_*_hardened: index patches by major kernel version
Date: Thu, 23 Apr 2020 19:12:14 +0000
Message-ID: <85880.c618602671@nixpkgs.nixlore.dev>
In-Reply-To: <85880@nixpkgs.nixlore.dev>
References: <85880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85880#issuecomment-618602671
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why the tests didn't run...

ofborg will only run if the attr matches exactly. It doesn't comprehend glob or expansion syntax. https://github.com/NixOS/ofborg#automatic-building
