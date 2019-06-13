From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packageOverrides not applied to replaceStdenv's argument. Breaks ccacheStdenv
Date: Thu, 13 Jun 2019 13:36:38 +0000
Message-ID: <62121.c501705932@nixpkgs.nixlore.dev>
In-Reply-To: <62121@nixpkgs.nixlore.dev>
References: <62121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62121#issuecomment-501705932
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's indeed a bug and should not exist, however, `packageOverrides` isn't really maintained anymore either since the way forward is overlays.

Talk about deprecating `packageOverrides` https://github.com/NixOS/nixpkgs/issues/43266
