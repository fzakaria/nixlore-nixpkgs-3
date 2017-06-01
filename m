From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Keep older versions of cmdliner and ocp-indent
Date: Thu, 01 Jun 2017 21:54:06 +0000
Message-ID: <26286.c305631700@nixpkgs.nixlore.dev>
In-Reply-To: <26286@nixpkgs.nixlore.dev>
References: <26286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26286#issuecomment-305631700
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added `ocp-indent-1.5.2` (attribute `ocpIndent_1_5_2`) so that `ocp-index` can be built successfully. Currently `ocp-index` does not compile with newer versions of `ocp-indent`.
