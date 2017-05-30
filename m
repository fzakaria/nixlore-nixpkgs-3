From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: Don't change the rpath to point to gcc4.9
Date: Tue, 30 May 2017 09:10:19 +0000
Message-ID: <26213.c304819814@nixpkgs.nixlore.dev>
In-Reply-To: <26213@nixpkgs.nixlore.dev>
References: <26213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26213#issuecomment-304819814
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg I've applied the changes as you suggested. In fact I've removed all explicit mentions of gcc. Let me know if the code is now idiomatic or not. :)
