From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot link to binary
Date: Sun, 07 May 2017 14:23:06 +0000
Message-ID: <25284.c299709529@nixpkgs.nixlore.dev>
In-Reply-To: <25284@nixpkgs.nixlore.dev>
References: <25284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25284#issuecomment-299709529
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have a space character here https://github.com/johnramsden/NixOS/commit/e9446ad3ba8b6de3bf28bd5a05374c92c492cf6d#diff-162a1061d291896411fa1ebeefa8c1fcR121 in between `--` and `replace` which is breaking substitution.
