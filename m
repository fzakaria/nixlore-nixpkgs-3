From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can one control the encoding used by writeText ?
Date: Wed, 02 May 2018 07:56:15 +0000
Message-ID: <39847.c385894883@nixpkgs.nixlore.dev>
In-Reply-To: <39847@nixpkgs.nixlore.dev>
References: <39847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39847#issuecomment-385894883
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix strings are just byte strings (except `\0`) with no specific encoding attached. So just writing UTF-8 text in string literals should just work, no?
