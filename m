From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: latexindent broken due to missing perl modules
Date: Thu, 19 Apr 2018 14:12:49 +0000
Message-ID: <35537.c382751789@nixpkgs.nixlore.dev>
In-Reply-To: <35537@nixpkgs.nixlore.dev>
References: <35537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35537#issuecomment-382751789
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing the following perl dependencies to my user environment makes latexindent work:

```
      perlPackages.YAMLTiny
      perlPackages.FileHomeDir
      perlPackages.UnicodeLineBreak
```
