From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update to chromium causes yellow boxes in the UI
Date: Wed, 09 Nov 2016 18:29:34 +0000
Message-ID: <17958.c259487906@nixpkgs.nixlore.dev>
In-Reply-To: <17958@nixpkgs.nixlore.dev>
References: <17958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17958#issuecomment-259487906
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the output (libexec) is missing the file chrome_200_percent.pak, which is present in google-chrome. Looking at the source ui/resources/BUILD.gn, seems like the build system simply does not generate this file.
