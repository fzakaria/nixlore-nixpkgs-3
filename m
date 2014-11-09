From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Include mkDerivation arguments in the result as a debugging tool
Date: Sun, 09 Nov 2014 12:44:49 +0000
Message-ID: <4910.c62302177@nixpkgs.nixlore.dev>
In-Reply-To: <4910@nixpkgs.nixlore.dev>
References: <4910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4910#issuecomment-62302177
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is it more useful than `.drvAttrs`?

Because mkDerviation does some magic… Although right now it is just
buildInputs name mangling, you are right.
