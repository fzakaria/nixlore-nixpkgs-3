From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monosat: Fix Linux build
Date: Wed, 26 Jun 2019 22:14:17 +0000
Message-ID: <63827.c506064696@nixpkgs.nixlore.dev>
In-Reply-To: <63827@nixpkgs.nixlore.dev>
References: <63827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63827#issuecomment-506064696
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And maybe the Darwin/Linux closure size difference is because the Darwin build doesn't `includeJava`?
