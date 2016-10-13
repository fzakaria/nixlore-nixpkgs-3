From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.interfaces.<name?>.ip4 address lost after suspend
Date: Thu, 13 Oct 2016 21:41:29 +0000
Message-ID: <19521.c253647194@nixpkgs.nixlore.dev>
In-Reply-To: <19521@nixpkgs.nixlore.dev>
References: <19521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19521#issuecomment-253647194
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe worth toggling `networking.useNetworkd` and see if the alternative works.
