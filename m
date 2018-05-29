From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tilix package is broken
Date: Tue, 29 May 2018 21:42:19 +0000
Message-ID: <41188.c392955380@nixpkgs.nixlore.dev>
In-Reply-To: <41188@nixpkgs.nixlore.dev>
References: <41188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41188#issuecomment-392955380
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was right, it's the same issue.
I created https://github.com/NixOS/nixpkgs/pull/41226 as a workaround fix till binutils gets bumped to 2.31.
