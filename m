From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-fonts: Fix output hash
Date: Sat, 03 Sep 2016 14:38:04 +0000
Message-ID: <18092.c244550022@nixpkgs.nixlore.dev>
In-Reply-To: <18092@nixpkgs.nixlore.dev>
References: <18092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18092#issuecomment-244550022
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the error, with sandboxing enabled. Perhaps that is what makes a difference. @Balletie are you using sandboxed builds? (your original report indicates you do not)
