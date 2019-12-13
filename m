From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdftk: reinit at 3.0.8
Date: Fri, 13 Dec 2019 16:42:35 +0000
Message-ID: <75534.c565513008@nixpkgs.nixlore.dev>
In-Reply-To: <75534@nixpkgs.nixlore.dev>
References: <75534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75534#issuecomment-565513008
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I double checked, ryantm actually uses TOFU :) https://github.com/ryantm/nixpkgs-update/blob/1aa24ed735ab8ce504eaa79ae34a93fe40ff230a/src/Update.hs#L188

If it looks good to you we could merge, I might be adding this way of building to other gradle derivations.
