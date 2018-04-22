From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub inconsistent hash
Date: Sun, 22 Apr 2018 00:03:36 +0000
Message-ID: <39308.c383342466@nixpkgs.nixlore.dev>
In-Reply-To: <39308@nixpkgs.nixlore.dev>
References: <39308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39308#issuecomment-383342466
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe diff those paths? I would guess it's to do something with case-insensitivity or Unicode normalization on MacOS.
