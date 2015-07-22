From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreclr: disable i686 build
Date: Wed, 22 Jul 2015 07:49:08 +0000
Message-ID: <8939.c123597800@nixpkgs.nixlore.dev>
In-Reply-To: <8939@nixpkgs.nixlore.dev>
References: <8939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8939#issuecomment-123597800
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not the right way. Set `platforms = [ "x86_64-linux" ];`.
