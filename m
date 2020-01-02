From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.scipy fails to build
Date: Thu, 02 Jan 2020 01:09:42 +0000
Message-ID: <76499.c570099076@nixpkgs.nixlore.dev>
In-Reply-To: <76499@nixpkgs.nixlore.dev>
References: <76499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76499#issuecomment-570099076
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have been a build failure caused by sphinx not building. I can't reproduce on nixpkgs `master` or `release-19.09` branches anymore.
