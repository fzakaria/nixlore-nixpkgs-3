From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt4 build fails during installPhase [Darwin]
Date: Tue, 26 Sep 2017 18:45:26 +0000
Message-ID: <28385.c332296819@nixpkgs.nixlore.dev>
In-Reply-To: <28385@nixpkgs.nixlore.dev>
References: <28385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28385#issuecomment-332296819
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it's something that we would want committed to the repo, but overriding the installPhase and manually copying bin, include, etc does result in working output.
