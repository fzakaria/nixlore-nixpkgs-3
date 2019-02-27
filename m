From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: 0.86.4 -> 0.87.1
Date: Wed, 27 Feb 2019 13:57:13 +0000
Message-ID: <55383.c467870795@nixpkgs.nixlore.dev>
In-Reply-To: <55383@nixpkgs.nixlore.dev>
References: <55383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55383#issuecomment-467870795
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I pushed two Python package updates that may fix ffmpeg and unifi. You're sure aiounifi, which isn't yet packaged, isn't needed for the unifi component to work at all? https://github.com/home-assistant/home-assistant/blob/0.87.1/requirements_all.txt#L136
