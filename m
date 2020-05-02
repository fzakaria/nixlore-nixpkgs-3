From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: add zeek module and fix zeekctl to deploy it.
Date: Sat, 02 May 2020 07:17:14 +0000
Message-ID: <86494.c622777999@nixpkgs.nixlore.dev>
In-Reply-To: <86494@nixpkgs.nixlore.dev>
References: <86494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86494#issuecomment-622777999
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim @marsam @pSub. Sorry, I can not deploy the Zeekctl on NixOS. I still got an error output like this 
`Error: cannot create working directory for zeek` (https://github.com/zeek/zeekctl/blob/7e65a34905ec9684c442da5f737fe75beb94aae6/ZeekControl/control.py#L175

  if you have time do a PR test or debug this issue. I really confuse what happed about this error outpout. I can deploy it and works well on other Linux which installed nix.
