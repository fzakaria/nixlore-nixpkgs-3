From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: init at 2.9.5
Date: Fri, 21 Aug 2015 08:33:19 +0000
Message-ID: <9378.c133330604@nixpkgs.nixlore.dev>
In-Reply-To: <9378@nixpkgs.nixlore.dev>
References: <9378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9378#issuecomment-133330604
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speaking of long build times, why don't you have `enableParallelBulding = true;`? I had no problem building with it, and cmake projects tend to be reliable in this respect.
