From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Tue, 24 Sep 2019 18:48:26 +0000
Message-ID: <53416.c534696900@nixpkgs.nixlore.dev>
In-Reply-To: <53416@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#issuecomment-534696900
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @worldofpeace I've fixed the descriptions and the hashes of the python packages. There are also new packages extracted from the funkwhale NixOs module. You will see that I've disabled the check phase for half of them, I didn't find obvious ways to make tests pass for those, and my python abilities are limited. If you want to merge the python packages separately, should I prepare distinct pull requests ?
