From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: avoid unecessary rebuilds when gemdir changes
Date: Mon, 23 Sep 2019 12:01:30 +0000
Message-ID: <68641.c534068642@nixpkgs.nixlore.dev>
In-Reply-To: <68641@nixpkgs.nixlore.dev>
References: <68641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68641#issuecomment-534068642
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth I wouldn't mind removing the magic either. I had the idea initially but am not holding strongly onto it. The idea was to simplify each bundlerApp declaration but it's probably not worth saving 20 characters per derivation.
