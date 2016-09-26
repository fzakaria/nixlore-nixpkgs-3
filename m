From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlton: darwin bootstrap fixes
Date: Mon, 26 Sep 2016 17:45:07 +0000
Message-ID: <18930.c249642701@nixpkgs.nixlore.dev>
In-Reply-To: <18930@nixpkgs.nixlore.dev>
References: <18930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18930#issuecomment-249642701
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm you were right: I couldn't reproduce the missing header error I ran into. I've removed the `buildInputs` chnage.
