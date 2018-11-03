From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dhallPackages and add current Prelude
Date: Sat, 03 Nov 2018 21:19:34 +0000
Message-ID: <49116.c435621714@nixpkgs.nixlore.dev>
In-Reply-To: <49116@nixpkgs.nixlore.dev>
References: <49116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49116#issuecomment-435621714
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch: I think the only part I'm not sure about is whether there will ever be Dhall packages other than the Prelude underneath `dhallPackages`.  It seems like in most cases people will use Dhall's built-in import system to retrieve Dhall packages rather than Nix
