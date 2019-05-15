From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: 4.6.2 -> 4.9.0
Date: Wed, 15 May 2019 05:08:30 +0000
Message-ID: <61453.c492505255@nixpkgs.nixlore.dev>
In-Reply-To: <61453@nixpkgs.nixlore.dev>
References: <61453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61453#issuecomment-492505255
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done the same thing in https://github.com/NixOS/nixpkgs/pull/61348 . Our commits for qtcreator update is identical. I'l need to rebase my branch if it gets in.
Edit: Patch for botan (aarch64 compability) isn't needed anymore, i think, cause there is not botan dependency in new qtcreator.
