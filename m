From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: extension types are not available during checkPhase
Date: Sat, 23 Jan 2016 18:13:47 +0000
Message-ID: <12574.c174209627@nixpkgs.nixlore.dev>
In-Reply-To: <12574@nixpkgs.nixlore.dev>
References: <12574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12574#issuecomment-174209627
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ahh yes, that could be. So for example with nosetests, I should invoke nosetests $out or something like that.
