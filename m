From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: fix build
Date: Thu, 21 May 2020 12:52:06 +0000
Message-ID: <88111.c632068557@nixpkgs.nixlore.dev>
In-Reply-To: <88111@nixpkgs.nixlore.dev>
References: <88111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88111#issuecomment-632068557
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue: my wrapper left the pkg-config `share/` behind. Fixing now.
