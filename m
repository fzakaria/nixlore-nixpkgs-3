From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchelf: 0.10-pre-20180108 -> 0.10-pre-20180509, minor touchup
Date: Tue, 21 Aug 2018 23:36:46 +0000
Message-ID: <45449.c414856062@nixpkgs.nixlore.dev>
In-Reply-To: <45449@nixpkgs.nixlore.dev>
References: <45449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45449#issuecomment-414856062
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably `doCheck = false;` on Darwin will fix it, it's just compiling the test code which can't work given Darwin doesn't use ELF.
