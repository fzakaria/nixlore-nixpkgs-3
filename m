From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcef: init at 51.0.2704.47-1414
Date: Wed, 04 Jan 2017 03:34:19 +0000
Message-ID: <15648.c270287833@nixpkgs.nixlore.dev>
In-Reply-To: <15648@nixpkgs.nixlore.dev>
References: <15648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15648#issuecomment-270287833
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: This looks good. The merge conflicts should be trivial.

I think we should be able to use this to build "Brackets" which is currently just using a binary blob. Similarly, "libchromiumcontent" should be buildable using this same method and enable us to build Electron from source.
