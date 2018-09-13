From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxnd, libndtypes: refactor add support for darwin
Date: Thu, 13 Sep 2018 19:24:17 +0000
Message-ID: <46578.c421123081@nixpkgs.nixlore.dev>
In-Reply-To: <46578@nixpkgs.nixlore.dev>
References: <46578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46578#issuecomment-421123081
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I have made the changes that you requested for cross compatibiliy.

Just to make sure that I understand correctly. Using a variable `CCLD` is useful because it indicates that you are using a compiler to determine the linker.  Setting `LD=gcc` can be confusing and is not good style. Is that correct?
