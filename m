From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] man-db > man
Date: Thu, 10 Mar 2016 18:33:13 +0000
Message-ID: <13816.c194992878@nixpkgs.nixlore.dev>
In-Reply-To: <13816@nixpkgs.nixlore.dev>
References: <13816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13816#issuecomment-194992878
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, let's split it up: changing the default `man` provider shouldn't be very controversial, I hope. I believe those translations there aren't translations of any pages but of the strings emitted by man itself. We can extract a lightweight bin/man + lib/*, giving ~0.3 MB.
