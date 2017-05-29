From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure size: strongswan depends on GCC
Date: Mon, 29 May 2017 13:09:52 +0000
Message-ID: <26159.c304657635@nixpkgs.nixlore.dev>
In-Reply-To: <26159@nixpkgs.nixlore.dev>
References: <26159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26159#issuecomment-304657635
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bah, there apparently is deliberately a global variable named `lib` in strongswan...
