From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python keyring library fails to build on Darwin
Date: Fri, 28 Jul 2017 06:31:29 +0000
Message-ID: <27681.c318572379@nixpkgs.nixlore.dev>
In-Reply-To: <27681@nixpkgs.nixlore.dev>
References: <27681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27681#issuecomment-318572379
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it creates a temporary keyring? I don't know how separated that can be done in Darwin. Otherwise, indeed, feel free to disable these tests.
