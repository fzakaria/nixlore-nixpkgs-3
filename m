From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Deduplicate some filterSource invocations
Date: Wed, 30 Aug 2017 11:41:32 +0000
Message-ID: <28722.c325965189@nixpkgs.nixlore.dev>
In-Reply-To: <28722@nixpkgs.nixlore.dev>
References: <28722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28722#issuecomment-325965189
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin `cleanSources` is a library function, it's not just intended for Nixpkgs...
