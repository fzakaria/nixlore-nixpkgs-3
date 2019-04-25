From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rls: 1.31.7 -> 1.34.0
Date: Thu, 25 Apr 2019 19:26:31 +0000
Message-ID: <60181.c486806490@nixpkgs.nixlore.dev>
In-Reply-To: <60181@nixpkgs.nixlore.dev>
References: <60181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60181#issuecomment-486806490
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added libiconv unconditionnally because it would also be needed on musl on linux etc.
