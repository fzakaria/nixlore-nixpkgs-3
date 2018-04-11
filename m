From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gap: 4r8p3 -> 4r8p10
Date: Wed, 11 Apr 2018 10:32:52 +0000
Message-ID: <38754.c380405912@nixpkgs.nixlore.dev>
In-Reply-To: <38754@nixpkgs.nixlore.dev>
References: <38754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38754#issuecomment-380405912
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a flag. Its all-or-nothing. I thought about doing `keepPackages ? [ "GAPDoc" "autopgrp" ]` instead, but that would probably be annoying to people who just want a no compromises gap installation.
