From: "dsferruzza" <dsferruzza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] veracrypt: 1.22 -> 1.23 / truecrypt: remove and alias to veracrypt
Date: Thu, 25 Oct 2018 09:04:44 +0000
Message-ID: <49074.c432972917@nixpkgs.nixlore.dev>
In-Reply-To: <49074@nixpkgs.nixlore.dev>
References: <49074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49074#issuecomment-432972917
X-GitHub-Login: dsferruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @c0bw3b !
Thanks for this PR!

This makes sense for me to remove TrueCrypt: VeraCrypt is more mature/secure/tested and can mount TC volumes. Not to mention TrueCrypt has been abandoned years ago...

I have 2 questions about ce67a63dbec461ff91723b3037f015c28c701c07:
1. You remove code that allowed to build VC without GUI support (to use it via CLI); why?
2. Why did you changed the license? It seems that the `VeraCrypt License` is still the one (https://www.veracrypt.fr/code/VeraCrypt/tree/License.txt).

Also, for my culture, what is the `install` command you used in the `installPhase` script?

Have a nice day!
