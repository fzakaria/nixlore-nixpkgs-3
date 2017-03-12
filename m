From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bumblebee does not build on 17.03
Date: Sun, 12 Mar 2017 19:25:32 +0000
Message-ID: <23799.c285968204@nixpkgs.nixlore.dev>
In-Reply-To: <23799@nixpkgs.nixlore.dev>
References: <23799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23799#issuecomment-285968204
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce that on ade5837 and the error suggests that something is wrong with your gawk binary. Perhaps an FS corruption? Could you run `nix-store --verify-path /nix/store/hkzcransq2fc2rd47rph5gifr06nw7lz-gawk-4.1.3/`?
