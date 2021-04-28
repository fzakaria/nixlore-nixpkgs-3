From: "shuhaowu" <shuhaowu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using bundlerEnv with the gem kubeclient fails with a NameError
Date: Wed, 28 Apr 2021 17:15:17 +0000
Message-ID: <83442.c828630551@nixpkgs.nixlore.dev>
In-Reply-To: <83442@nixpkgs.nixlore.dev>
References: <83442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83442#issuecomment-828630551
X-GitHub-Login: shuhaowu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm the above solves the issue. I observed another case today where if i `require "minitest"` twice, the second time will double include and cause some exceptions.
