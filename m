From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SML/NJ does not compile on Mac
Date: Thu, 02 Mar 2017 15:09:53 +0000
Message-ID: <16018.c283679322@nixpkgs.nixlore.dev>
In-Reply-To: <16018@nixpkgs.nixlore.dev>
References: <16018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16018#issuecomment-283679322
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's great progress @veprbl! Do you know why we filter out so many symbols from `libSystem`? Maybe we could whitelist these symbols as problems arise, but I'd like to better understand the motivation since we're working around a problem of our own creation.
