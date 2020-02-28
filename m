From: "xavierzwirtz" <xavierzwirtz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildPythonApplication: added withPackages
Date: Fri, 28 Feb 2020 02:35:52 +0000
Message-ID: <81157.c592281705@nixpkgs.nixlore.dev>
In-Reply-To: <81157@nixpkgs.nixlore.dev>
References: <81157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81157#issuecomment-592281705
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ya, you are correct, overriding the derivation and using `propagatedBuildInputs` to add the plugin works. This PR is silly. Thanks for the pointer.
