From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java: multiple variations to install zulu on darwin and linux
Date: Fri, 01 Mar 2019 02:08:13 +0000
Message-ID: <56549.c468514198@nixpkgs.nixlore.dev>
In-Reply-To: <56549@nixpkgs.nixlore.dev>
References: <56549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56549#issuecomment-468514198
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah - zulu should be the prebuilt version of openjdk. We should probably get rid of the openjdk/darwin/ as that is confusing to have.
