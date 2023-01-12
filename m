From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.03] tensorflow-tensorboard requires tensorflow python module to be importable
Date: Thu, 12 Jan 2023 00:36:38 +0000
Message-ID: <61173.c1379659909@nixpkgs.nixlore.dev>
In-Reply-To: <61173@nixpkgs.nixlore.dev>
References: <61173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61173#issuecomment-1379659909
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this was fixed in tensorboard 2 added in https://github.com/NixOS/nixpkgs/pull/83518 and tensorboard 1 was removed in https://github.com/NixOS/nixpkgs/pull/108696, please comment or reopen if this is not the case.
