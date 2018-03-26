From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunner-pass: init at version v1.3.0
Date: Mon, 26 Mar 2018 09:09:49 +0000
Message-ID: <37494.c376098235@nixpkgs.nixlore.dev>
In-Reply-To: <37494@nixpkgs.nixlore.dev>
References: <37494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37494#issuecomment-376098235
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo It depends :) In this case there are no binaries expected to be invoked by a user in the output, there are only some shared objects that are loaded by krunner so the `makeWrapper` approach wouldn't work.
