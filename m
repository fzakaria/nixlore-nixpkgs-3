From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Format the config file
Date: Mon, 30 Jan 2017 19:31:54 +0000
Message-ID: <22209.c276165150@nixpkgs.nixlore.dev>
In-Reply-To: <22209@nixpkgs.nixlore.dev>
References: <22209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22209#issuecomment-276165150
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are probably right here. `nginfmt` should remove extra lines (quote, [neighbouring empty lines are collapsed to at most two empty lines](https://github.com/1connect/nginx-config-formatter/commit/fe5c77d2a503644bebee2caaa8b222c201c0603d#diff-04c6e90faac2675aa89e2176d2eec7d8R7))
