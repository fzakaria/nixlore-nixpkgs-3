From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati_unfree fails to compile with newer kernel versions
Date: Sat, 06 Jun 2015 01:39:50 +0000
Message-ID: <2912.c109496523@nixpkgs.nixlore.dev>
In-Reply-To: <2912@nixpkgs.nixlore.dev>
References: <2912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2912#issuecomment-109496523
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Driver needs an update to 15.5, which might fix your compilation issues? (I'll swap across to an ati card and test the update sometime in the coming week if nobody beats me to it)

It's unlikely that your issues with 3.19 and 4.0 are the _same_ compilation issues that this thread had initially, which were fixed in one of the ati driver updates.
