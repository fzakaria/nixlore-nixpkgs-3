From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add virtualenvwrapper and its dependencies
Date: Tue, 22 Jul 2014 21:54:22 +0000
Message-ID: <3314.c49806754@nixpkgs.nixlore.dev>
In-Reply-To: <3314@nixpkgs.nixlore.dev>
References: <3314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3314#issuecomment-49806754
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@geerds you can `nix-env '<nixpkgs>' -i -A pythonPackages.virtualenvwrapper`, but you will slowly appreciate nix-shell or nix-build and avoid installing stuff in your profile.
