From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark-dev: init at 1.99.7
Date: Thu, 30 Jul 2015 23:13:40 +0000
Message-ID: <8956.c126517153@nixpkgs.nixlore.dev>
In-Reply-To: <8956@nixpkgs.nixlore.dev>
References: <8956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8956#issuecomment-126517153
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, we should aim for only stable packages in nixpkgs, so it's a -1 from me.

Are there any changes in this new expression apart from "name" and "src"? If not, I think using a local overrideDerivation is better. For example, this PR is already "outdated", as the latest development version is a ".8". With a local overrideDerivation you can more easily keep up with upstream and adjust to you own pace/desire to keep up.
