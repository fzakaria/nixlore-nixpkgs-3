From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use HTTPS for all URLs
Date: Thu, 10 Mar 2016 14:04:45 +0000
Message-ID: <13809.c194858510@nixpkgs.nixlore.dev>
In-Reply-To: <13809@nixpkgs.nixlore.dev>
References: <13809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13809#issuecomment-194858510
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http -> https transition wouldn't improve privacy too much, as it's still visible who you connect to, when, and how much you download. I believe that's often good enough to determine what files you downloaded exactly.

BTW, https seems much easier to compromise that to find a plausible second pre-image of a given hash. Note that the best _arbitrary_-preimage attack on md5 [has compexity > 2^120](https://en.wiki2.org/wiki/Md5+Milds.5#Preimage_vulnerability). Compare that to the amount of zero-day exploits on common https implementations during the last couple of years...
