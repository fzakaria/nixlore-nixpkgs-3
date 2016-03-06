From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backblaze-b2: merge wtih b2 and update to 0.4.4
Date: Sun, 06 Mar 2016 22:29:50 +0000
Message-ID: <13716.c193008628@nixpkgs.nixlore.dev>
In-Reply-To: <13716@nixpkgs.nixlore.dev>
References: <13716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13716#issuecomment-193008628
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevincox please give it another test drive. The bash completion script doesn't have to match the binarie's name but it's indeed good practice. It's crucial that the script uses the right name all over the place. I have decided to use `sed` for this (mission uncritical) task to keep the maintenance for such a volatile file at a minimum.
