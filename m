From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: document that *Alias options support comma separated values
Date: Tue, 13 Feb 2018 19:48:07 +0000
Message-ID: <34843.r96275950@nixpkgs.nixlore.dev>
In-Reply-To: <34843@nixpkgs.nixlore.dev>
References: <34843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34843#pullrequestreview-96275950
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is fine for now but we should eventually convert these options to lists of strings which iirc the module system would merge nicely.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
