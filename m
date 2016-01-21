From: "knupfer" <knupfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add nginxModules.brotli
Date: Thu, 21 Jan 2016 21:17:09 +0000
Message-ID: <12525.c173710341@nixpkgs.nixlore.dev>
In-Reply-To: <12525@nixpkgs.nixlore.dev>
References: <12525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12525#issuecomment-173710341
X-GitHub-Login: knupfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed the typo and changed the names. How should we proceed? Should I remove brotliUnstable and update brotli?
I've tested the module on my server and it works fine, albeit the algo is disappointingly slow for on the fly compression
