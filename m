From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] oprofile: depend on kernel headers to correctly compile 'operf' util.
Date: Mon, 12 Oct 2015 14:49:38 +0000
Message-ID: <10346.c147420908@nixpkgs.nixlore.dev>
In-Reply-To: <10346@nixpkgs.nixlore.dev>
References: <10346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10346#issuecomment-147420908
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've copied the dependency logic from glibc package. There is the same overriding. Why should I create something different?
OK. I'll create another commit...
