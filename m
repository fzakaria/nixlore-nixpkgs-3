From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove PATH assumption from fhs-userenv.
Date: Tue, 15 Dec 2015 13:17:34 +0000
Message-ID: <11710.c164760183@nixpkgs.nixlore.dev>
In-Reply-To: <11710@nixpkgs.nixlore.dev>
References: <11710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11710#issuecomment-164760183
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what caused it but this issue came up a couple of days ago on master. [This commit](https://github.com/NixOS/nixpkgs/commit/9b33ec1764c34d5e9d542f59ce932209941b64f1) looks suspicious for triggering the issue but a good idea to do. Also you have linked `fhs-chrootenv` where as I was using `fhs-userenv`.
