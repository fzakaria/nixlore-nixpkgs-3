From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `guardian-agent`
Date: Sat, 29 Jun 2019 14:04:43 +0000
Message-ID: <63834.c506959301@nixpkgs.nixlore.dev>
In-Reply-To: <63834@nixpkgs.nixlore.dev>
References: <63834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63834#issuecomment-506959301
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens while I thought the same, I changed my mind because of two things. First of all there is sadly no alternative to this and mosh won't implement one, they own recommendation is actually using guardian-agent (as per https://github.com/mobile-shell/mosh/issues/120#issuecomment-418008147). And in the second place, the author of the project, Dima Kogan, did reply to my mail almost instantly, so while this is marked as beta, I think we should ship it with NixOS and help catch any outstanding bugs/problems with it.
