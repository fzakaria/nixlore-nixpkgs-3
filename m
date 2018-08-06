From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: dont inconditionnally include glibc
Date: Mon, 06 Aug 2018 19:18:57 +0000
Message-ID: <44538.c410822758@nixpkgs.nixlore.dev>
In-Reply-To: <44538@nixpkgs.nixlore.dev>
References: <44538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44538#issuecomment-410822758
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cc-wrapper change seems fine. Not sure what's going on with the staging change however. BTW check out `stdenvNoLibs` which might also help.
