From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypandoc: 1.2.0 -> 1.3.3
Date: Tue, 14 Feb 2017 11:41:17 +0000
Message-ID: <22782.c279685435@nixpkgs.nixlore.dev>
In-Reply-To: <22782@nixpkgs.nixlore.dev>
References: <22782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22782#issuecomment-279685435
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have patched out the two tests, the second one was a real bug triggered by having dashes in the tmp dir, reported here: https://github.com/bebraw/pypandoc/pull/130
