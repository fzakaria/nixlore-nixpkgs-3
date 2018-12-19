From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pathpy: skip performance test
Date: Wed, 19 Dec 2018 22:54:33 +0000
Message-ID: <52548.c448774768@nixpkgs.nixlore.dev>
In-Reply-To: <52548@nixpkgs.nixlore.dev>
References: <52548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52548#issuecomment-448774768
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh just noticed the rebuild count. I think with 101-500 and most of them probably light python packages, I should be able to get away without staging.
